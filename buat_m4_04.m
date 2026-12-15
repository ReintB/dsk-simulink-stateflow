% Materi 4 praktikum 4: lampu sein
% Hasil: m4_04_lampu_sein.slx (butuh Stateflow)

mdl = 'm4_04_lampu_sein';
ch = mulai(mdl);

data(ch, 'left_lever', 'Input'); data(ch, 'right_lever', 'Input');
data(ch, 'left_light', 'Output'); data(ch, 'right_light', 'Output');

off = keadaan(ch, [300 50 180 90], 'OFF', 'entry:', 'left_light=0; right_light=0;');
kiri  = keadaan(ch, [30 250 240 300], 'LEFT');
kanan = keadaan(ch, [510 250 240 300], 'RIGHT');
awal(ch, off);
isi(kiri, 'left_light');
isi(kanan, 'right_light');

pindah(ch, off, kiri,  '[left_lever==1 && right_lever==0]', 9, 0);
pindah(ch, off, kanan, '[right_lever==1 && left_lever==0]', 3, 0);
pindah(ch, kiri, off,  '[left_lever==0 && right_lever==0]', 2, 7);
pindah(ch, kanan, off, '[left_lever==0 && right_lever==0]', 10, 5);

saklar(mdl, 'kiri', 1, 100, '0', '1');
saklar(mdl, 'kanan', 2, 220, '0', '1');
blok(mdl, 'Sinks/Display', 'lampu_kiri',  [540 100 630 140]);
blok(mdl, 'Sinks/Display', 'lampu_kanan', [540 220 630 260]);
garis(mdl, 'Chart/1', 'lampu_kiri/1');
garis(mdl, 'Chart/2', 'lampu_kanan/1');
interaktif(mdl);
selesai(mdl, 'Run, lalu uji: kiri, netral, kanan, netral (klik dua kali saklar).')

%% --- fungsi bantu ---
function isi(induk, lampu)
    p = induk.Position;
    nyala = keadaan(induk, [p(1)+40 p(2)+55 160 60],  'ON',  ['entry: ' lampu '=1;']);
    mati  = keadaan(induk, [p(1)+40 p(2)+200 160 60], 'OFF', ['entry: ' lampu '=0;']);
    awal(induk, nyala);
    pindah(induk, nyala, mati, 'after(0.5,sec)', 7, 11);
    pindah(induk, mati, nyala, 'after(0.5,sec)', 1, 5);
end
function ch = mulai(mdl)
    if bdIsLoaded(mdl), close_system(mdl, 0); end
    sfnew(mdl);
    rt = sfroot;
    ch = rt.find('-isa', 'Stateflow.Chart', 'Path', [mdl '/Chart']);
    ch.ActionLanguage = 'MATLAB';
    ch.ChartUpdate = 'DISCRETE';
    ch.SampleTime = '0.1';
    set_param([mdl '/Chart'], 'Position', [320 60 460 320]);
end
function data(ch, nama, jenis)
    d = Stateflow.Data(ch);
    d.Name = nama;
    d.Scope = jenis;
    if ~strcmp(jenis, 'Input')
        d.DataType = 'double';
        d.Props.Array.Size = '1';
    end
end
function s = keadaan(induk, pos, varargin)
    s = Stateflow.State(induk);
    s.Position = pos;
    s.LabelString = strjoin(varargin, newline);
end
function awal(induk, tujuan, label)
    t = Stateflow.Transition(induk);
    t.Destination = tujuan;
    t.DestinationOClock = 0;
    p = tujuan.Position;
    t.SourceEndpoint = [p(1)+p(3)/2, p(2)-25];
    t.Midpoint = [p(1)+p(3)/2, p(2)-12];
    if nargin > 2, t.LabelString = label; end
end
function pindah(induk, dari, ke, label, jamDari, jamKe)
    t = Stateflow.Transition(induk);
    t.Source = dari;
    t.Destination = ke;
    t.SourceOClock = jamDari;
    t.DestinationOClock = jamKe;
    t.LabelString = label;
end
function blok(mdl, lib, nama, pos, varargin)
    add_block(['simulink/' lib], [mdl '/' nama], 'Position', pos, varargin{:});
end
function garis(mdl, dari, ke)
    add_line(mdl, dari, ke, 'autorouting', 'on');
end
function saklar(mdl, nama, port, y, nilaiAwal, nilaiLain)
    blok(mdl, 'Sources/Constant', [nama '_a'], [40 y 80 y+20], 'Value', nilaiAwal);
    blok(mdl, 'Sources/Constant', [nama '_b'], [40 y+28 80 y+48], 'Value', nilaiLain);
    blok(mdl, 'Signal Routing/Manual Switch', nama, [140 y+8 180 y+40]);
    garis(mdl, [nama '_a/1'], [nama '/1']);
    garis(mdl, [nama '_b/1'], [nama '/2']);
    garis(mdl, [nama '/1'], sprintf('Chart/%d', port));
end
function interaktif(mdl)
    set_param(mdl, 'StopTime', 'inf');
    try
        set_param(mdl, 'EnablePacing', 'on', 'PacingRate', 1);
    catch
        disp('Aktifkan manual: Simulation > Pacing Options')
    end
end
function selesai(mdl, pesan)
    save_system(mdl);
    open_system(mdl);
    open_system([mdl '/Chart']);
    disp(pesan)
end
