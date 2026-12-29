% Converted from MATLAB Live Script (randomwalk_Vibrations_.mlx) to plain .m for readability on GitHub.
% This code simulates multiple random walks with a specified number of steps (num_steps) and a specified number of simulations (num_simulations). Each step in the random walk is either +1 or -1, chosen randomly. The positions of the walker at each time step are stored and plotted for each simulation.
clear
% Parameters

num_steps = 1000; % Number of steps in the random walk
num_simulations = 10; % Number of simulations to run

% Initialize arrays to store positions
positions = zeros(num_steps+1, num_simulations);

% Perform random walks
for sim = 1:num_simulations
    for step = 2:num_steps+1
        % Generate a random step (1 or -1) for each time step
        step_size = 2*randi([0,1],1) - 1;
        % Update position based on the random step
        positions(step, sim) = positions(step-1, sim) + step_size;
    end
end

% Plotting
figure;
hold on;
for sim = 1:num_simulations
    plot(1:num_steps+1, positions(:, sim), 'LineWidth', 1.5);
end
xlabel('Time Steps');
ylabel('Position');
title('Random Walk Simulations');

%legend('Simulation 1', 'Simulation 2', 'Simulation 3'); % Add legend for each simulation
% Let's consider an engineering application of random walk, specifically in the context of diffusion-limited aggregation (DLA). DLA is a process where particles randomly move and aggregate together to form complex structures. It has applications in material science, physics, and even computer graphics for simulating fractal patterns.
% In this code:
% We define parameters such as grid size, number of particles, maximum steps per particle, and aggregation radius.
% We initialize a grid and place a seed particle at the center.
% For each particle, we perform a random walk until it either reaches an aggregated area (DLA) or reaches the maximum steps.
% Aggregated particles are marked on the grid.
% Finally, we plot the resulting aggregated structure, which resembles a fractal pattern typical of DLA simulations.
% This example demonstrates how random walk simulations can be applied in engineering to model and study complex aggregation phenomena, such as diffusion-limited aggregation, which has implications in materials science and pattern formation.
clear
% Parameters
grid_size = 101; % Size of the grid (e.g., 101 x 101)
num_particles = 1000; % Number of particles to simulate
max_steps = 1000; % Maximum number of steps for each particle
aggregation_radius = 3; % Radius for aggregation check

% Initialize grid
grid = zeros(grid_size, grid_size);

% Start with a seed particle at the center of the grid
start_x = ceil(grid_size / 2);
start_y = ceil(grid_size / 2);
grid(start_x, start_y) = 1;

% Create initial plot
figure;
h = imagesc(grid);
colormap(gray);
axis equal;
xlabel('X');
ylabel('Y');
title('Diffusion-Limited Aggregation (DLA)');
drawnow;

% Simulate random walk and update plot
for particle = 1:num_particles
    % Initialize particle position
    x = start_x;
    y = start_y;
    
    % Perform random walk
    for step = 1:max_steps
        % Randomly choose a direction (up, down, left, right)
        direction = randi([1, 4]);
        
        % Move the particle based on the chosen direction
        if direction == 1 % Up
            y = max(y - 1, 1); % Ensure within grid bounds
        elseif direction == 2 % Down
            y = min(y + 1, grid_size); % Ensure within grid bounds
        elseif direction == 3 % Left
            x = max(x - 1, 1); % Ensure within grid bounds
        else % Right
            x = min(x + 1, grid_size); % Ensure within grid bounds
        end
        
        % Check if the particle has reached an aggregated area
        if sum(sum(grid(x-aggregation_radius:x+aggregation_radius, y-aggregation_radius:y+aggregation_radius))) > 0
            grid(x, y) = 1; % Aggregate the particle
            break; % Exit the random walk loop
        end
    end
    
    % Update the plot with the current state of the grid
    set(h, 'CData', grid);
    drawnow;
end

%  Here's an example of using Monte Carlo simulation in engineering to estimate the reliability of a mechanical system, specifically a simple spring-mass-damper system.
% Consider a system with the following parameters:
% We want to estimate the probability that the displacement of the mass exceeds a certain threshold (e.g., �
%  x_threshold=0.5 m) within a given time period (e.g., t=5 seconds) due to random fluctuations in the system parameters.
% Parameters
m = 1; % Mass (kg)
k = 100; % Spring constant (N/m)
c = 5; % Damping coefficient (Ns/m)
x0 = 0.1; % Initial displacement (m)
v0 = 0; % Initial velocity (m/s)
x_threshold = 0.5; % Displacement threshold (m)
t = 5; % Time period (s)

% Number of Monte Carlo simulations
num_simulations = 10000;

% Initialize array to store results
exceeded_threshold = zeros(num_simulations, 1);

for sim = 1:num_simulations
    % Randomly perturb system parameters within certain bounds (e.g., ±10%)
    m_perturbed = m * (1 + 0.1 * randn()); % Perturbed mass
    k_perturbed = k * (1 + 0.1 * randn()); % Perturbed spring constant
    c_perturbed = c * (1 + 0.1 * randn()); % Perturbed damping coefficient
    
    % Simulate the system
    [t_sim, x_sim] = ode45(@(t, x) spring_mass_damper(t, x, m_perturbed, k_perturbed, c_perturbed), [0 t], [x0; v0]);
    
    % Check if displacement exceeds threshold at any time
    if any(x_sim(:, 1) > x_threshold)
        exceeded_threshold(sim) = 1; % Mark as exceeded threshold
    end
end

% Calculate probability of exceeding threshold
probability_exceed_threshold = sum(exceeded_threshold) / num_simulations;

% Display the probability
disp(['Estimated probability of exceeding threshold: ' num2str(probability_exceed_threshold)]);

% Function for the ODE solver
%  let's modify the spring-mass-damper system to include nonlinearities. We'll introduce a cubic nonlinearity in the spring force, making the equation of motion:
% α represents the strength of the cubic nonlinearity.
% We'll then use Monte Carlo simulation to estimate the probability that the displacement of the mass exceeds a certain threshold within a given time period due to these nonlinearities.
% Parameters
m = 1; % Mass (kg)
k = 100; % Spring constant (N/m)
c = 1; % Damping coefficient (Ns/m)
alpha = 10; % Nonlinearity strength
x0 = 0.1; % Initial displacement (m)
v0 = 0.5; % Initial velocity (m/s)
x_threshold = 0.1; % Displacement threshold (m)
t = 5; % Time period (s)

% Number of Monte Carlo simulations
num_simulations = 10000;

% Initialize array to store results
exceeded_threshold = zeros(num_simulations, 1);

for sim = 1:num_simulations
    % Randomly perturb system parameters within certain bounds (e.g., ±10%)
    m_perturbed = m * (1 + 0.1 * randn()); % Perturbed mass
    k_perturbed = k * (1 + 0.1 * randn()); % Perturbed spring constant
    c_perturbed = c * (1 + 0.1 * randn()); % Perturbed damping coefficient
    
    % Simulate the system with nonlinearities
    [t_sim, x_sim] = ode45(@(t, x) spring_mass_damper_nonlinear(t, x, m_perturbed, k_perturbed, c_perturbed, alpha), [0 t], [x0; v0]);
    
    % Check if displacement exceeds threshold at any time
    if any(x_sim(:, 1) > x_threshold)
        exceeded_threshold(sim) = 1; % Mark as exceeded threshold
    end
end

% Calculate probability of exceeding threshold
probability_exceed_threshold = sum(exceeded_threshold) / num_simulations;

% Display the probability
disp(['Estimated probability of exceeding threshold: ' num2str(probability_exceed_threshold)]);

% Function for the nonlinear ODE solver

function dxdt = spring_mass_damper_nonlinear(t, x, m, k, c, alpha)
    dxdt = zeros(2, 1);
    dxdt(1) = x(2);
    dxdt(2) = (-k * x(1) - c * x(2) - alpha * x(1)^3) / m;
end

function dxdt = spring_mass_damper(t, x, m, k, c)
    dxdt = zeros(2, 1);
    dxdt(1) = x(2);
    dxdt(2) = (-k * x(1) - c * x(2)) / m;
end


