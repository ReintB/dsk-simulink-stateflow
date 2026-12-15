% Materi 4 praktikum 6: fungsi MATLAB dan Simulink
% Hasil: m4_06_integrasi.slx (butuh Stateflow)

mdl = 'm4_06_integrasi';
ch = mulai(mdl);

data(ch, 'u', 'Input'); data(ch, 'y', 'Output'); data(ch, 'x', 'Local');

fm = Stateflow.EMFunction(ch);
fm.Position = [520 330 180 70];
fm.LabelString = 'out2 = mat(in2)';
fm.Script = sprintf('function out2 = mat(in2)\nout2 = in2^2;\nend\n');

fs = Stateflow.SLFunction(ch);
fs.Position = [520 60 180 70];
fs.LabelString = 'Out1 = simu(In1)';

a = keadaan(ch, [30 60 130 70],   'A');
b = keadaan(ch, [280 60 160 100], 'B', 'entry:', 'x=3;', 'y=simu(x);');
c = keadaan(ch, [280 300 160 80], 'C', 'entry: y=mat(x);');
awal(ch, a);
pindah(ch, a, b, 'after(3,sec)', 3, 9);
pindah(ch, b, c, '[u==3]', 6, 0);

% isi Simulink Function: Out1 = 2 * In1
try
    sub = [mdl '/Chart/simu'];
    g = find_system(sub, 'SearchDepth', 1, 'LookUnderMasks', 'all', 'FindAll', 'on', 'Type', 'line');
    delete_line(g);
    blok(mdl, 'Math Operations/Gain', 'Chart/simu/Gain', [150 80 190 110], 'Gain', '2');
    masuk = find_system(sub, 'SearchDepth', 1, 'LookUnderMasks', 'all', 'BlockType', 'Inport');
    keluar = find_system(sub, 'SearchDepth', 1, 'LookUnderMasks', 'all', 'BlockType', 'Outport');
    garis(sub, [get_param(masuk{1}, 'Name') '/1'], 'Gain/1');
    garis(sub, 'Gain/1', [get_param(keluar{1}, 'Name') '/1']);
catch err
    disp(['Isi manual Simulink Function simu dengan Gain 2. Pesan: ' err.message])
end

saklar(mdl, 'sw_u', 1, 160, '0', '3');
blok(mdl, 'Sinks/Display', 'Display', [540 170 630 210]);
garis(mdl, 'Chart/1', 'Display/1');
interaktif(mdl);
selesai(mdl, 'Run: setelah 3 s y = 6. Klik dua kali sw_u (u = 3): y = 9.')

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
