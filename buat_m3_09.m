% Praktikum 9: quarter car, domain s
% Jalankan dari Command Window atau tombol Run. Hasil: m3_09_quarter_car_domain_s.slx

mc = 300; ms = 40; k1 = 15000; k2 = 150000; c1 = 1500;   % nilai CONTOH

mdl = 'm3_09_quarter_car_domain_s';
if bdIsLoaded(mdl), close_system(mdl, 0); end
new_system(mdl);

blok(mdl, 'Sources/Step', 'x', [30 85 60 115], 'Time', '0', 'After', '1');
blok(mdl, 'Continuous/Transfer Fcn', 'Jalan_ke_roda', [110 70 250 130], 'Numerator', '[k2]', 'Denominator', '[ms c1 k1+k2]');
blok(mdl, 'Math Operations/Sum', 'Sum', [300 90 320 130], 'IconShape', 'rectangular', 'Inputs', '++');
blok(mdl, 'Continuous/Transfer Fcn', 'Roda_ke_badan', [380 75 520 135], 'Numerator', '[c1 k1]', 'Denominator', '[mc c1 k1]');
blok(mdl, 'Sinks/Scope', 'Scope', [640 90 670 120]);
blok(mdl, 'Sinks/To Workspace', 'simpan_yc', [640 150 700 180], 'VariableName', 'yc', 'SaveFormat', 'Timeseries');
blok(mdl, 'Continuous/Transfer Fcn', 'Umpan_balik', [380 210 520 270], 'Numerator', '[c1 k1]', 'Denominator', '[ms c1 k1+k2]', 'Orientation', 'left');

garis(mdl, 'x/1', 'Jalan_ke_roda/1');
garis(mdl, 'Jalan_ke_roda/1', 'Sum/1');
garis(mdl, 'Sum/1', 'Roda_ke_badan/1');
garis(mdl, 'Roda_ke_badan/1', 'Scope/1');
garis(mdl, 'Roda_ke_badan/1', 'simpan_yc/1');
garis(mdl, 'Roda_ke_badan/1', 'Umpan_balik/1');
garis(mdl, 'Umpan_balik/1', 'Sum/2');

set_param(mdl, 'StopTime', '3', 'MaxStep', '0.001');
% parameter dimuat otomatis saat model dibuka lagi
set_param(mdl, 'PreLoadFcn', 'mc = 300; ms = 40; k1 = 15000; k2 = 150000; c1 = 1500;   % nilai CONTOH');
save_system(mdl);
open_system(mdl);
sim(mdl);
open_system([mdl '/Scope']);
disp('yc harus sama dengan yc pada praktikum 8')

%% --- fungsi bantu ---
function blok(mdl, lib, nama, pos, varargin)
    add_block(['simulink/' lib], [mdl '/' nama], 'Position', pos, varargin{:});
end
function garis(mdl, dari, ke)
    add_line(mdl, dari, ke, 'autorouting', 'on');
end
