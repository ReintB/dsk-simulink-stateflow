% Materi 4 praktikum 5: entry, during, exit
% Hasil: m4_05_state_actions.slx (butuh Stateflow)

mdl = 'm4_05_state_actions';
ch = mulai(mdl);

data(ch, 'u', 'Input'); data(ch, 'y', 'Output');
a = keadaan(ch, [260 50 150 70],   'A', 'entry: y=3;');
c = keadaan(ch, [40 230 170 110],  'C', 'entry: y=0;', 'exit: y=10;');
b = keadaan(ch, [460 230 170 110], 'B', 'entry: y=u+1;', 'during: y=u;', 'exit: y=-u;');
e = keadaan(ch, [40 440 170 60],   'E');
d = keadaan(ch, [460 440 170 60],  'D');
awal(ch, a);
pindah(ch, a, c, '[u>0]', 9, 0);      % dibuat lebih dulu = urutan 1
pindah(ch, a, b, '[u<=0]', 3, 0);
pindah(ch, b, d, 'after(3,sec)', 6, 0);
pindah(ch, c, e, 'after(1,sec)', 6, 0);

blok(mdl, 'Sources/Constant', 'u', [120 175 160 205], 'Value', '-2');
blok(mdl, 'Sinks/Scope', 'Scope', [560 175 590 205]);
garis(mdl, 'u/1', 'Chart/1');
garis(mdl, 'Chart/1', 'Scope/1');
set_param(mdl, 'StopTime', '6');
selesai(mdl, 'u = -2 sudah dijalankan. Lalu ganti u menjadi 5 dan Run lagi.');
sim(mdl);
open_system([mdl '/Scope']);

%% --- fungsi bantu ---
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
