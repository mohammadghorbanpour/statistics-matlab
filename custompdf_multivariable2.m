% Converted from MATLAB Live Script (custompdf_multivariable2.mlx) to plain .m for readability on GitHub.
clc
clear
close all
rng('default')
% Define the joint probability distribution function (PDF) for a multivariable random variable (x, y)
pdf_func_multivar = @(x, y) ...
     (x >= 0 & x <= 1 & y >= 0 & y <= 1) .* (x+1.5*y.^2) + ... % Define the function for 0 <= x <= 1 and 0 <= y <= 1
     (x > 1 & y > 1) .* 0; % Define the function for x > 1 and y > 1
% Define the proposal distribution function for x and y
proposal_func_x = @(x) 2.5;
proposal_func_y = @(y) 2.5;

% Generate random samples using acceptance-rejection sampling
num_samples = 100000; % Number of samples to generate

samples = zeros(num_samples, 2);
accepted_samples = 0;

while accepted_samples < num_samples
    x_proposal = rand();
    y_proposal = rand();
    
    if rand() < pdf_func_multivar(x_proposal, y_proposal) / (1.5 * proposal_func_x(x_proposal) * proposal_func_y(y_proposal))
        accepted_samples = accepted_samples + 1;
        samples(accepted_samples, :) = [x_proposal, y_proposal];
    end
end

% Plot the generated random samples along with the joint PDF
figure;

% Plot the 3D surface of the joint PDF
[X, Y] = meshgrid(linspace(0, 1, 50), linspace(0, 1, 50));
Z = pdf_func_multivar(X, Y);
subplot(1, 2, 1);
surf(X, Y, Z, 'EdgeColor', 'none');
xlabel('X');
ylabel('Y');
zlabel('Probability Density');
title('Joint PDF Surface');

% Calculate the 3D histogram bin counts
edges_x = linspace(0, 1, 20);
edges_y = linspace(0, 1, 20);
hist_counts = hist3(samples, 'Edges', {edges_x, edges_y});
norm_hist_counts = hist_counts / sum(hist_counts(:));

% Plot the 3D histogram of the generated samples using bar3
subplot(1, 2, 2);
histogram2(samples(:,1), samples(:,2), 'Normalization', 'pdf', 'DisplayStyle', 'bar3');
xlabel('X Bin');
ylabel('Y Bin');
zlabel('Probability Density (Normalized)');
title('3D Histogram of Random Samples');

colormap(jet); % Set colormap for better visualization

suptitle('Joint PDF Surface and 3D Histogram of Random Samples');
