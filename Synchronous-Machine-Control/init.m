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

%% PWM / carrier (triangle counter in Modulation/Gate Signals/Subsystem)
f_pwm = 1/T_c;                                  % switching frequency [Hz] (= controller rate -> synchronous sampling)
PWM_B6.NumTicksPerCycle = round(1/(f_pwm*TA));  % plant steps per carrier period (counter runs 0 -> N/2 -> 0)
Dc_RZM_lb = 0;                                  % duty cycle limits of the modulation [1]
Dc_RZM_ub = 1;

%% Controller limits
u_dq_max = params.Udc/sqrt(3);        % max. voltage amplitude (linear SVPWM range) [V]
M_max    = params.M_MN;                 % torque limit of speed controller [Nm]

%% Controler Parameters
Kp_speed = 1.36035;
Ki_speed = 246.74;

Kp_current = 38.5781;
Ki_current = 89191.2;