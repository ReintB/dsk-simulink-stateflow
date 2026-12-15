% Praktikum 8: quarter car, domain waktu
% Jalankan dari Command Window atau tombol Run. Hasil: m3_08_quarter_car_domain_waktu.slx

mc = 300; ms = 40; k1 = 15000; k2 = 150000; c1 = 1500;   % nilai CONTOH

mdl = 'm3_08_quarter_car_domain_waktu';
if bdIsLoaded(mdl), close_system(mdl, 0); end
new_system(mdl);

blok(mdl, 'Math Operations/Sum', 'Sum_badan', [150 50 170 100], 'IconShape', 'rectangular', 'Inputs', '++');
blok(mdl, 'Math Operations/Gain', 'satu_per_mc', [210 60 260 90], 'Gain', '1/mc');
blok(mdl, 'Continuous/Integrator', 'Int_vc', [320 60 350 90]);
blok(mdl, 'Continuous/Integrator', 'Int_yc', [460 60 490 90]);
blok(mdl, 'Math Operations/Sum', 'Sum_dv', [400 150 440 170], 'IconShape', 'rectangular', 'Inputs', '-+', 'Orientation', 'left');
blok(mdl, 'Math Operations/Gain', 'c1', [280 145 330 175], 'Gain', 'c1', 'Orientation', 'left');
blok(mdl, 'Math Operations/Sum', 'Sum_dy', [520 230 560 250], 'IconShape', 'rectangular', 'Inputs', '-+', 'Orientation', 'left');
blok(mdl, 'Math Operations/Gain', 'k1', [280 225 330 255], 'Gain', 'k1', 'Orientation', 'left');
blok(mdl, 'Sources/Step', 'x', [20 405 50 435], 'Time', '0', 'After', '1');
blok(mdl, 'Math Operations/Sum', 'Sum_x', [80 400 100 440], 'IconShape', 'rectangular', 'Inputs', '+-');
blok(mdl, 'Math Operations/Gain', 'k2', [120 405 160 435], 'Gain', 'k2');
blok(mdl, 'Math Operations/Sum', 'Sum_roda', [200 320 220 440], 'IconShape', 'rectangular', 'Inputs', '--+');
blok(mdl, 'Math Operations/Gain', 'satu_per_ms', [260 365 310 395], 'Gain', '1/ms');
blok(mdl, 'Continuous/Integrator', 'Int_vs', [360 365 390 395]);
blok(mdl, 'Continuous/Integrator', 'Int_ys', [500 365 530 395]);
blok(mdl, 'Signal Routing/Mux', 'Mux', [640 200 645 260], 'Inputs', '2');
blok(mdl, 'Sinks/Scope', 'Scope', [690 215 720 245]);

garis(mdl, 'Sum_badan/1', 'satu_per_mc/1');
garis(mdl, 'satu_per_mc/1', 'Int_vc/1');
garis(mdl, 'Int_vc/1', 'Int_yc/1');
garis(mdl, 'Int_vc/1', 'Sum_dv/1');
garis(mdl, 'Int_vs/1', 'Sum_dv/2');
garis(mdl, 'Sum_dv/1', 'c1/1');
garis(mdl, 'Int_yc/1', 'Sum_dy/1');
garis(mdl, 'Int_ys/1', 'Sum_dy/2');
garis(mdl, 'Sum_dy/1', 'k1/1');
garis(mdl, 'c1/1', 'Sum_badan/1');
garis(mdl, 'k1/1', 'Sum_badan/2');
garis(mdl, 'x/1', 'Sum_x/1');
garis(mdl, 'Int_ys/1', 'Sum_x/2');
garis(mdl, 'Sum_x/1', 'k2/1');
garis(mdl, 'c1/1', 'Sum_roda/1');
garis(mdl, 'k1/1', 'Sum_roda/2');
garis(mdl, 'k2/1', 'Sum_roda/3');
garis(mdl, 'Sum_roda/1', 'satu_per_ms/1');
garis(mdl, 'satu_per_ms/1', 'Int_vs/1');
garis(mdl, 'Int_vs/1', 'Int_ys/1');
garis(mdl, 'Int_yc/1', 'Mux/1');
garis(mdl, 'Int_ys/1', 'Mux/2');
garis(mdl, 'Mux/1', 'Scope/1');

set_param(mdl, 'StopTime', '3', 'MaxStep', '0.001');
% parameter dimuat otomatis saat model dibuka lagi
set_param(mdl, 'PreLoadFcn', 'mc = 300; ms = 40; k1 = 15000; k2 = 150000; c1 = 1500;   % nilai CONTOH');
save_system(mdl);
open_system(mdl);
sim(mdl);
open_system([mdl '/Scope']);
disp('Kurva 1 = badan (yc), kurva 2 = roda (ys)')

%% --- fungsi bantu ---
function blok(mdl, lib, nama, pos, varargin)
    add_block(['simulink/' lib], [mdl '/' nama], 'Position', pos, varargin{:});
end
function garis(mdl, dari, ke)
    add_line(mdl, dari, ke, 'autorouting', 'on');
end
