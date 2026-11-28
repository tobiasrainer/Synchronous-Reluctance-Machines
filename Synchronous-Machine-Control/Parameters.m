%% MODEL PARAMETERS OF THE SYNCHRONOUS MACHINE
params = struct();
params.psi_pm = 0.36;                       % permanent magnet flux linkage [Vs]
params.I_N    = 14.0;                       % rated stator current [A]
params.M_MN   = 21.0;                       % rated torque [Nm]
params.R_s    = 1.2;                        % stator resistance [Ohm]
params.L_s    = 12e-3;                      % stator inductance [H]
params.tau_s  = params.L_s/params.R_s;      % stator time constant [s]
params.p      = 3;                          % pole pair number [1]
params.J_m    = 5.0e-3;                     % moment of inertia of the rotor [kg m^2]
params.C_W    = 0*1.0e-3;                   % friction coefficient [N m s]
params.L_dd   = params.L_s;
params.L_qq   = params.L_s;
params.L_dq   = 0;
params.L_qd   = 0;

%% INVERTER
params.Udc    = 560;                        % DC-link voltage [V] (rectified 400 V grid: sqrt(2)*400 = 566 V)

%% EXPORT STRUCT
outFile = fullfile(fileparts(mfilename('fullpath')), 'Parameters.mat');
save(outFile, 'params');
fprintf('Parameters exported to %s\n', outFile);