clear; clc; close all;

%% Init for synchronous machine model (SynchronousMachine.slx)
modelName = 'SynchronousMachine';
if ~bdIsLoaded(modelName)
    open_system(modelName);
end

load('Parameters.mat', 'params');

%% Simulation
TA       = 1e-6;        % step size [s]
tSimStop = 2;           % stop time [s]