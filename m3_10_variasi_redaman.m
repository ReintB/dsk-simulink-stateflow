% Praktikum 10: variasi koefisien redaman
% Memakai model m3_09_quarter_car_domain_s.slx di folder yang sama.

mdl = 'm3_09_quarter_car_domain_s';
load_system(mdl);          % dimuat dulu agar c1 di dalam loop tidak tertimpa

figure; hold on
for c1 = [500 1500 4000]
    out = sim(mdl, 'StopTime', '3', 'MaxStep', '0.001');
    plot(out.yc, 'LineWidth', 1.2, 'DisplayName', sprintf('c1 = %d', c1))
    fprintf('c1 = %4d  ->  puncak yc = %.2f\n', c1, max(out.yc.Data));
end
legend; grid on
title('Pengaruh redaman pada badan mobil')
xlabel('waktu (s)'); ylabel('yc')
c1 = 1500;                 % kembalikan ke nilai awal
