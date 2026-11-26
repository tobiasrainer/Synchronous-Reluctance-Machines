%% Init for synchronous machine model (SynchronousMachine.slx)
modelName = 'SynchronousMachine';
if ~bdIsLoaded(modelName)
    open_system(modelName);
end
%% Electrical parameters
Rs     = 0.05;      % stator resistance [Ohm]
p      = 2;         % pole pairs
Psi_pm = 1e-3;      % permanent magnet flux linkage [Vs]

%% Inductances (constant for now, later replaced by look-up tables)
Ld  = 1e-5;         % d-axis inductance [H]
Lq  = 1e-5;         % q-axis inductance [H]
Ldd = Ld;           % L_Delta(1,1)
Ldq = 0;            % L_Delta(1,2)
Lqd = 0;            % L_Delta(2,1)
Lqq = Lq;           % L_Delta(2,2)

%% Mechanical parameters
J_m = 1e-2;         % moment of inertia [kg m^2]
C_W = 0;            % viscous friction coefficient [Nm s/rad]

%% Simulation
TA       = 1e-6;    % step size [s]
tSimStop = 0.2;     % stop time [s]
