% Praktikum 7: DC servo motor, domain s
% Jalankan dari Command Window atau tombol Run. Hasil: m3_07_motor_dc_domain_s.slx

Ra = 1; L = 0.5; J = 0.01; b = 0.1; Kt = 0.01; Kb = 0.01;   % nilai CONTOH

mdl = 'm3_07_motor_dc_domain_s';
if bdIsLoaded(mdl), close_system(mdl, 0); end
new_system(mdl);

blok(mdl, 'Sources/Constant', 'v', [30 85 60 115], 'Value', '5');
blok(mdl, 'Math Operations/Sum', 'Sum', [110 90 130 130], 'IconShape', 'rectangular', 'Inputs', '+-');
blok(mdl, 'Continuous/Transfer Fcn', 'Listrik', [180 85 260 135], 'Numerator', '[1]', 'Denominator', '[L Ra]');
blok(mdl, 'Math Operations/Gain', 'Kt', [310 95 350 125], 'Gain', 'Kt');
blok(mdl, 'Continuous/Transfer Fcn', 'Mekanik', [400 85 480 135], 'Numerator', '[1]', 'Denominator', '[J b]');
blok(mdl, 'Sinks/Scope', 'Scope', [570 95 600 125]);
blok(mdl, 'Math Operations/Gain', 'Kb', [310 190 350 220], 'Gain', 'Kb', 'Orientation', 'left');

garis(mdl, 'v/1', 'Sum/1');
garis(mdl, 'Sum/1', 'Listrik/1');
garis(mdl, 'Listrik/1', 'Kt/1');
garis(mdl, 'Kt/1', 'Mekanik/1');
garis(mdl, 'Mekanik/1', 'Scope/1');
garis(mdl, 'Mekanik/1', 'Kb/1');
garis(mdl, 'Kb/1', 'Sum/2');

set_param(mdl, 'StopTime', '3', 'MaxStep', '0.001');
% parameter dimuat otomatis saat model dibuka lagi
set_param(mdl, 'PreLoadFcn', 'Ra = 1; L = 0.5; J = 0.01; b = 0.1; Kt = 0.01; Kb = 0.01;   % nilai CONTOH');
save_system(mdl);
open_system(mdl);
sim(mdl);
open_system([mdl '/Scope']);
disp('Harus sama dengan hasil praktikum 6')

%% --- fungsi bantu ---
function blok(mdl, lib, nama, pos, varargin)
    add_block(['simulink/' lib], [mdl '/' nama], 'Position', pos, varargin{:});
end
function garis(mdl, dari, ke)
    add_line(mdl, dari, ke, 'autorouting', 'on');
end
