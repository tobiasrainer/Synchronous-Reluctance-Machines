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

%% Controller timing
T_c = 1e-4;                                         % controller cycle time [s]
NumTicksPerCycle_Controller = round(T_c/TA);        % plant steps per controller cycle

%% PWM / carrier
f_pwm = 1/T_c;                                  % switching frequency [Hz]
NumTicksPerCycle_PWM_B6 = round(1/(f_pwm*TA));  % plant steps per carrier period
Dc_RZM_lb = 0;                                  % duty cycle limits of the modulation [1]
Dc_RZM_ub = 1;                                  % duty cycle limits of the modulation [0]

%% Controller limits
u_dq_max = params.Udc/sqrt(3);                  % max. voltage amplitude (linear SVPWM range) [V]
M_max    = params.M_MN;                         % torque limit of speed controller [Nm]

%% Controler Parameters
Kp_speed = 1.36035;
Ki_speed = 246.74;

Kp_current = 38.5781;
Ki_current = 89191.2;