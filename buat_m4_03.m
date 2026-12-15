% Materi 4 praktikum 3: traffic light
% Hasil: m4_03_traffic_light.slx (butuh Stateflow)

mdl = 'm4_03_traffic_light';
ch = mulai(mdl);

data(ch, 'red', 'Output'); data(ch, 'green', 'Output'); data(ch, 'yellow', 'Output');
r = keadaan(ch, [220 60 180 100],  'RED',    'entry:', 'red=1; green=0; yellow=0;');
g = keadaan(ch, [420 280 180 100], 'GREEN',  'entry:', 'red=0; green=1; yellow=0;');
k = keadaan(ch, [30 280 180 100],  'YELLOW', 'entry:', 'red=0; green=0; yellow=1;');
awal(ch, r);
pindah(ch, r, g, 'after(50,sec)', 3, 0);
pindah(ch, g, k, 'after(50,sec)', 9, 3);
pindah(ch, k, r, 'after(3,sec)', 0, 9);

blok(mdl, 'Signal Routing/Mux', 'Mux', [540 120 545 260], 'Inputs', '3');
blok(mdl, 'Sinks/Scope', 'Scope', [610 175 640 205]);
for i = 1:3, garis(mdl, sprintf('Chart/%d', i), sprintf('Mux/%d', i)); end
garis(mdl, 'Mux/1', 'Scope/1');
set_param(mdl, 'StopTime', '210');
selesai(mdl, 'Klik Run, lalu buka Scope. Lampu berganti di detik 50, 100, 103.');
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
