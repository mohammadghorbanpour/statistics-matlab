% Converted from MATLAB Live Script (Regression_Assumptions.mlx) to plain .m for readability on GitHub.
clc
clear
close all
rng(1); % Set random seed for reproducibility
n = 100; % Number of observations
x = randn(n, 1); % Random normal distribution data
y = 2*x + randn(n, 1);
plot(x,y,'o')

% Test for constant variance (No skedasiticity)
% In MATLAB, you can test for heteroscedasticity (unequal variance across groups or levels of a predictor) using various statistical tests and visualizations. Here are a few methods you can use:
% Breusch-Pagan Test:
% The Breusch-Pagan test is a commonly used test for heteroscedasticity in regression models. You can perform this test using the breuschpagan function from the Econometrics Toolbox.Here's an example of how to use the Breusch-Pagan test in MATLAB:
% Fit a regression model
mdl = fitlm(x, y); % X is your predictor variable, y is the response variable

% Calculate residuals
residuals = mdl.Residuals.Raw;

% Square residuals
squared_residuals = residuals.^2;

% Fit a regression model to squared residuals
mdl_squared = fitlm(x, squared_residuals);

% Obtain R-squared from the squared residuals model
rsquared_squared = mdl_squared.Rsquared.Ordinary;

% Calculate the test statistic
nobs = length(y);
test_statistic = nobs * rsquared_squared;

% Obtain p-value from chi-square distribution
pValue = 1 - chi2cdf(test_statistic, 1);

% Display results
disp(['Breusch-Pagan Test Statistics: ', num2str(test_statistic)])
disp(['p-value: ', num2str(pValue)])
if pValue < 0.05
    disp('Reject null hypothesis: There is evidence of heteroscedasticity.')
else
    disp('Fail to reject null hypothesis: There is no evidence of heteroscedasticity.')
end

% Display results
fprintf('Breusch-Pagan Test p-value: %.4f\n', pValue);

% Test of Indpendence of error terms (Autocorrelation)
% Replace the data generation and regression fitting steps with your actual data and regression model. The dw_stat value close to 2 indicates no autocorrelation (ideal for the Durbin-Watson test), and the dw_pval should be interpreted to determine the significance of any observed autocorrelation.
% Generate random time series data % Generate response variable with noise

% Fit linear regression model
mdl = fitlm(x, y);

% Perform Durbin-Watson test
[dw_pval,dw_stat] = dwtest(mdl);

% Display results
fprintf('Durbin-Watson Statistic: %.4f\n', dw_stat);
fprintf('Durbin-Watson p-value: %.4f\n', dw_pval);
residuals = mdl.Residuals.Raw;

% Create histogram
histogram(residuals)
xlabel('Residuals')
ylabel('Frequency')
title('Histogram of Residuals')
