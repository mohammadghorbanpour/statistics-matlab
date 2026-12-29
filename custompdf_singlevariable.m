% Converted from MATLAB Live Script (custompdf_singlevariable.mlx) to plain .m for readability on GitHub.
% Define the valid probability distribution function (PDF) for a single random variable
clc
clear
close all
rng('default')
pdf_func =@(x) ...
    (x < 0).* (0) + ... % Define the function for x < 0
    (x >= 0 & x <= 4).* 0.2.*x/4 + ... % Define the function for 0 <= x <= 4
    (x > 4 & x<=10).* (-0.2/6.*x+1/3)+...% Define the function for x > 4;
    (x>10).*0;   %Valid PDF over the range [0, 10]

lowbound=0;
upbound=10;
n=2000; % num of trpezoids
% Define the cumulative distribution function (CDF) based on the PDF
cdf_func = @(x) cumtrapz(linspace(lowbound, upbound, n), pdf_func(linspace(lowbound, upbound, n)));

% Number of random samples to generate
num_samples = 3000; % Number of samples

% Generate random numbers from a uniform distribution in the range [0, 1]
u = rand(num_samples, 1);

% Use inverse transform sampling to generate random samples from the PDF
x_samples = interp1(cdf_func(linspace(lowbound, upbound, n)), linspace(lowbound, upbound, n), u);

% Plot the generated random samples
figure;
histogram(x_samples, 'Normalization', 'pdf', 'BinWidth', 0.1); % Adjust bin width for better visualization
hold on;
fplot(pdf_func, [lowbound, upbound], 'LineWidth', 2);
xlabel('X');
ylabel('Probability Density');
title('Random Samples from Valid PDF using Inverse Transform Sampling');
legend('Empirical PDF', 'Actual PDF');
hold off;
