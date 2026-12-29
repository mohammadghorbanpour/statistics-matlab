% Converted from MATLAB Live Script (Diffusion.mlx) to plain .m for readability on GitHub.
% Parameters
num_particles = 1000;
num_steps = 100;
grid_size = 100;
time_step = 1; % Time step of the simulation

% Initialize positions
positions = randi([1, grid_size], num_particles, 2);

% Arrays to store MSD over time
msd_values = zeros(num_steps, 1);
time_values = (1:num_steps) * time_step;

% Random walk simulation
for step = 1:num_steps
    % Randomly move particles
    moves = randi([-1, 1], num_particles, 2);
    positions = positions + moves;

    % Apply boundary conditions (wrap around)
    positions(positions < 1) = grid_size;
    positions(positions > grid_size) = 1;

    % Calculate mean square displacement (MSD) for this step
    initial_positions = repmat([grid_size/2, grid_size/2], num_particles, 1); % Initial positions at grid center
    msd_values(step) = mean(sum((positions - initial_positions).^2, 2));
end

% Calculate diffusion coefficient
diffusion_coefficient = msd_values(end) / (4 * time_step);

% Display diffusion coefficient
fprintf('Diffusion Coefficient: %.2f\n', diffusion_coefficient);

% Plot random walk
figure;
scatter(positions(:, 1), positions(:, 2), 'Marker', '.', 'MarkerEdgeColor', 'b');
xlim([1, grid_size]);
ylim([1, grid_size]);
title('Diffusion Simulation');
xlabel('X Position');
ylabel('Y Position');
% \mathrm{MSD}=4D\ldotp \Delta t
% Where MSD is the mean square displacement, D is the diffusion coefficient, Δt is the time step of the simulation

% Plot mean square displacement (MSD) vs. time
figure;
plot(time_values, msd_values, 'b-');
title('Mean Square Displacement (MSD) vs. Time');
xlabel('Time');
ylabel('MSD');
grid on;

