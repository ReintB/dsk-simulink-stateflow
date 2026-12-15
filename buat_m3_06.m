% Praktikum 6: DC servo motor, domain waktu
% Jalankan dari Command Window atau tombol Run. Hasil: m3_06_motor_dc_domain_waktu.slx

Ra = 1; L = 0.5; J = 0.01; b = 0.1; Kt = 0.01; Kb = 0.01;   % nilai CONTOH

mdl = 'm3_06_motor_dc_domain_waktu';
if bdIsLoaded(mdl), close_system(mdl, 0); end
new_system(mdl);

blok(mdl, 'Sources/Constant', 'v', [30 85 60 115], 'Value', '5');
blok(mdl, 'Math Operations/Sum', 'Sum_listrik', [100 80 120 140], 'IconShape', 'rectangular', 'Inputs', '+--');
blok(mdl, 'Math Operations/Gain', 'satu_per_L', [150 95 190 125], 'Gain', '1/L');
blok(mdl, 'Continuous/Integrator', 'Int_arus', [230 95 260 125]);
blok(mdl, 'Math Operations/Gain', 'Kt', [320 95 360 125], 'Gain', 'Kt');
blok(mdl, 'Math Operations/Sum', 'Sum_torsi', [400 90 420 130], 'IconShape', 'rectangular', 'Inputs', '+-');
blok(mdl, 'Math Operations/Gain', 'satu_per_J', [460 95 500 125], 'Gain', '1/J');
blok(mdl, 'Continuous/Integrator', 'Int_kecepatan', [540 95 570 125]);
blok(mdl, 'Sinks/Scope', 'Scope', [680 95 710 125]);
blok(mdl, 'Math Operations/Gain', 'Ra', [230 180 270 210], 'Gain', 'Ra', 'Orientation', 'left');
blok(mdl, 'Math Operations/Gain', 'b', [500 180 540 210], 'Gain', 'b', 'Orientation', 'left');
blok(mdl, 'Math Operations/Gain', 'Kb', [360 250 400 280], 'Gain', 'Kb', 'Orientation', 'left');

garis(mdl, 'v/1', 'Sum_listrik/1');
garis(mdl, 'Sum_listrik/1', 'satu_per_L/1');
garis(mdl, 'satu_per_L/1', 'Int_arus/1');
garis(mdl, 'Int_arus/1', 'Kt/1');
garis(mdl, 'Kt/1', 'Sum_torsi/1');
garis(mdl, 'Sum_torsi/1', 'satu_per_J/1');
garis(mdl, 'satu_per_J/1', 'Int_kecepatan/1');
garis(mdl, 'Int_kecepatan/1', 'Scope/1');
garis(mdl, 'Int_arus/1', 'Ra/1');
garis(mdl, 'Ra/1', 'Sum_listrik/2');
garis(mdl, 'Int_kecepatan/1', 'Kb/1');
garis(mdl, 'Kb/1', 'Sum_listrik/3');
garis(mdl, 'Int_kecepatan/1', 'b/1');
garis(mdl, 'b/1', 'Sum_torsi/2');

set_param(mdl, 'StopTime', '3', 'MaxStep', '0.001');
% parameter dimuat otomatis saat model dibuka lagi
set_param(mdl, 'PreLoadFcn', 'Ra = 1; L = 0.5; J = 0.01; b = 0.1; Kt = 0.01; Kb = 0.01;   % nilai CONTOH');
save_system(mdl);
open_system(mdl);
sim(mdl);
open_system([mdl '/Scope']);
disp('Kecepatan akhir diharapkan sekitar 0.5 rad/s')

%% --- fungsi bantu ---
function blok(mdl, lib, nama, pos, varargin)
    add_block(['simulink/' lib], [mdl '/' nama], 'Position', pos, varargin{:});
end
function garis(mdl, dari, ke)
    add_line(mdl, dari, ke, 'autorouting', 'on');
end
