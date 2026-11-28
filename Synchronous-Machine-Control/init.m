clear; clc; close all;

%% Init for synchronous machine model (SynchronousMachine.slx)
modelName = 'SynchronousMachine';
if ~bdIsLoaded(modelName)
    open_system(modelName);
end

load('Parameters.mat', 'params');

%% Simulation
TA       = 1e-6;        % step size [s]
tSimStop = 4;           % stop time [s]

%% Controller timing (triggered subsystem)
T_c = 1e-4;                             % controller cycle time [s] (10 kHz, = Ts in Control_design_*.m)
NumTicksPerCycle = round(T_c/TA);       % plant steps per controller cycle -> Clock triggers every T_c

%% Controller limits
u_dq_max = params.U_dc/sqrt(3);         % max. voltage amplitude (linear SVPWM range) [V]
M_max    = params.M_MN;                 % torque limit of speed controller [Nm]

%% Controler Parameters
Kp_speed = 1.36035;
Ki_speed = 246.74;

Kp_current = 38.5781;
Ki_current = 89191.2;