%% Clear workspace and command window
clearvars, clc, close all
disp('Workspace cleared')

%% Load parameters
disp('Loading simulation parameters')

a = 5;                                % description
b = 2;                                % description
K_p = 10;                             % description

%% Simulation Configuration
% Set simulation parameters
t_end = 10;                             % [s] Simulation time
dt = 0.010;                             % [s] Sampling time for input/numerical solver

%% Define simulation inputs
disp('Defining simulation inputs')

% r = timeseries([0 0 1 1], [0 2 2 t_end]);

%% Run Simulation
disp('Running simulation...')
tic
simMdl = 'ExampleModel';                % Model name
load_system(simMdl);

% Configure simulation parameters
set_param(simMdl, ...
    'Solver', 'ode45', ...              % Variable-step solver
    'StopTime', 't_end', ...            % Simulation time
    'MaxStep', 'dt', ...                % Maximum step size
    'ReturnWorkspaceOutputs', 'on')     % Return workspace outputs

% Run simulation
Y = sim(simMdl);
t_SimTime = toc;
disp(['- Elapsed simulation time: ', num2str(t_SimTime), ' seconds'])

%% Post-Processing and Visualization
disp('Plotting simulation results...')

figure(1); clf; set(gcf, 'Name', 'Controller performance');

    ax1 = subplot(2,1,1); hold on; grid on;
    title('State and measured output')

    plot(Y.y, 'linewidth',2, 'Color', '[0 0 0.6]')
    plot(Y.x, 'linewidth',2, 'Color', '[0 0.6 00]')

    xlabel('')
    ylabel('Quantity [units]')
    legend('y', 'x')

    ax2 = subplot(2,1,2); hold on; grid on;
    title('Measurement noise and disturbance')

    plot(Y.w,'linewidth',2, 'Color', '[0.6 0 0.6]')
    plot(Y.v,'linewidth',2, 'Color', '[0 0.6 0.6]')

    ylabel('Quantity [units]')
    xlabel('Time [s]')
    xlim([0 t_end])
    legend('w', 'v')
    linkaxes([ax1, ax2], 'x')



figure(2); clf; set(gcf, 'Name', 'Measurement noise and disturbance');

    ax1 = subplot(2,1,1); hold on; grid on;
    title('Reference and measured output')

    plot(Y.r,'k:','linewidth',2)
    plot(Y.y,'linewidth',2, 'Color', '[0 0 0.6]')

    xlabel('')
    ylabel('Quantity [units]')
    legend('r', 'y')

    ax2 = subplot(2,1,2); hold on; grid on;
    title('Control input')

    plot(Y.u,'linewidth',2, 'Color', '[0.6 0.6 0]')

    ylabel('Quantity [units]')
    xlabel('Time [s]')
    xlim([0 t_end])
    legend('u')
    linkaxes([ax1, ax2], 'x')

