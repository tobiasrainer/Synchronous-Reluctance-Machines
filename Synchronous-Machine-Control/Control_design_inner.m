clear; close all; clc;
load('Parameters.mat', 'params');
%% Model
Ts = 1e-4;
f = logspace(log10(10), log10(5e3), 500);
w = 2*pi*f;
G = 1./(1i*w*params.L_dd + params.R_s);
G_dB    = 20*log10(abs(G));
G_deg = unwrap(angle(G)) * 180/pi;

%% PI Control Design
f_c = 0.6e3;
w_c = 2*pi*f_c;
phi_pm = 60;
phi_c = 180 + phi_pm;
Ti = 1/w_c * tand(phi_c + 90 + atand((w_c * params.L_dd)/params.R_s));
Vi = sqrt((w_c*params.L_dd)^2 + params.R_s^2)*w_c/sqrt(1 + (Ti*w_c)^2);

%% PI Plant
R = Vi*(1 + Ti*1i*w)./(1i*w);
R_dB    = 20*log10(abs(R));
R_deg = unwrap(angle(R)) * 180/pi;

%% Open Loop Plant
T = R.*G;
T_dB = 20*log10(abs(T));
T_deg = unwrap(angle(T)) * 180/pi;

%% Print PI gains
Kp = Vi*Ti;
Ki = Vi;
fprintf('--- PI design ---\n');
fprintf('f_c    = %g Hz\n', f_c);
fprintf('PM     = %g deg\n', phi_pm);
fprintf('Kp     = %.6g\n', Kp);
fprintf('Ki     = %.6g 1/s\n', Ki);

%% Plot
figCL = figure('Name', 'Closed loop','Color',[1, 1, 1]);
tlCL  = tiledlayout(figCL, 2, 1, 'TileSpacing', 'compact');
axL = nexttile;
semilogx(f, G_dB, 'LineWidth', 1.5);
grid on; hold on;
ylabel('|G| (dB)');
axLph = nexttile;
semilogx(f, G_deg, 'LineWidth', 1.5);
grid on; hold on;
ylabel('arg(G) (deg)');
linkaxes([axL, axLph], 'x');
figCL = figure('Name', 'Open loop','Color',[1, 1, 1]);
tlCL  = tiledlayout(figCL, 2, 1, 'TileSpacing', 'compact');
axL = nexttile;
semilogx(f, T_dB, 'LineWidth', 1.5);
grid on; hold on;
xline(f_c, '--');
yline(0, '--');
ylabel('|R G| (dB)');
axLph = nexttile;
semilogx(f, T_deg, 'LineWidth', 1.5);
grid on; hold on;
xline(f_c, '--');
yline(phi_c - 360, '--');
ylabel('arg(R G) (deg)');
linkaxes([axL, axLph], 'x');