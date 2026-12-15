% Materi 4 praktikum 2: MP3 player
% Hasil: m4_02_mp3_player.slx (butuh Stateflow)

mdl = 'm4_02_mp3_player';
ch = mulai(mdl);

masukan = {'btnPlay', 'btnPause', 'btnStop', 'finished', 'btnNext', 'btnPrev'};
for i = 1:numel(masukan), data(ch, masukan{i}, 'Input'); end
data(ch, 'status', 'Output'); data(ch, 'posisi', 'Output'); data(ch, 'lagu', 'Output');

stopS = keadaan(ch, [40 80 160 90], 'STOP', 'entry:', 'status=0; posisi=0;');
playS = keadaan(ch, [500 60 230 200], 'PLAY', 'entry:', 'status=1;', 'during:', ...
    'posisi=posisi+0.1;', ...
    'if hasChangedTo(btnNext,1)', '  lagu=lagu+1; posisi=0;', 'end', ...
    'if hasChangedTo(btnPrev,1) && lagu>1', '  lagu=lagu-1; posisi=0;', 'end');
pauseS = keadaan(ch, [260 380 160 80], 'PAUSE', 'entry: status=2;');

awal(ch, stopS, '{lagu=1;}');
pindah(ch, stopS, playS, '[btnPlay==1]', 2, 10);
pindah(ch, playS, stopS, '[btnStop==1 || finished==1]', 9, 3);
pindah(ch, playS, pauseS, '[btnPause==1]', 6, 3);
pindah(ch, pauseS, playS, '[btnPlay==1]', 0, 7);
pindah(ch, pauseS, stopS, '[btnStop==1]', 9, 6);

set_param([mdl '/Chart'], 'Position', [320 40 460 400]);
for i = 1:numel(masukan)
    saklar(mdl, masukan{i}, i, 40+(i-1)*80, '0', '1');
end
keluaran = {'status', 'posisi', 'lagu'};
for i = 1:3
    blok(mdl, 'Sinks/Display', ['disp_' keluaran{i}], [540 60+(i-1)*120 640 100+(i-1)*120]);
    garis(mdl, sprintf('Chart/%d', i), ['disp_' keluaran{i} '/1']);
end
interaktif(mdl);
selesai(mdl, 'Tekan tombol: klik dua kali saklar (1), lalu klik dua kali lagi (kembali 0).')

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
