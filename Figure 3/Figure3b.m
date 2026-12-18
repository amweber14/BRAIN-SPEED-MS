%% FIGURE 3B
% This script plots N200 peaks for IGS1 and IGS2 ERPs using electrodes P3,
% P4, and Pz.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Load variables
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
IGS1_SES002_correct_peak_avg = 
IGS2_SES002_correct_peak_avg = 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Set parameters for figure
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
set(gcf, 'Color', 'w');

n = 20; 
baseBlue = [0.2 0.7 0.9]; 

% Create a matrix where every row is the same blue
colors = repmat(baseBlue, n, 1); % You can change this to make each participant is a different color

% x positions for plotting
x = [1 2];

% Determine y-axis limits
allVals = [IGS1_SES002_correct_peak_avg(:); IGS2_SES002_correct_peak_avg(:)];
yMin = min(allVals);
yMax = max(allVals);
yRange = yMax - yMin;
ylims = [yMin - 0.1*yRange, yMax + 0.25*yRange]; % extra top padding for text

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Helper function for p-value stars used later in script when plotting
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
getStars = @(p) ...
    (p < 0.001) * 1 + (p <= 0.001 & p < 0.01) * 2 + ...
    (p <= 0.01 & p < 0.05) * 3 + (p <= 0.05) * 4;
starLabels = ["***", "**", "*", "n.s."];

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Data prep
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Identifying peaks that are not negative. 
s1 = IGS1_SES002_correct_peak_avg(:);                                 
s2 = IGS2_SES002_correct_peak_avg(:);
badRows = any(isnan(s1) | s1 >= 0, 2) | any(isnan(s2) | s2 >= 0, 2);

% Removing peaks that are not negative. 
s1(badRows, :) = [];
s2(badRows, :) = [];

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Plotting 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
hold on;
for i = 1:length(s1)
    plot(x, [s1(i) s2(i)], '-', 'Color', [colors(i,:) 0.35], 'LineWidth', 1); % faint individual lines
    plot(x, [s1(i) s2(i)], 'o', 'Color', [colors(i,:) 0.35], 'MarkerFaceColor', colors(i,:), 'MarkerEdgeColor','none');
end
plot(x, [mean(s1) mean(s2)], '-ko', 'LineWidth', 2.5, 'MarkerFaceColor', 'k'); % bold mean line
xlim([0.5 2.5]); ylim(ylims);
xticks([1 2]); xticklabels({'IGS1','IGS2'});
ylabel('N1 Amplitude (\muV)'); title('N200 Amplitude: To-be-ignored vs. to-be-remembered (P3, Pz, and P4)');
set(gca, 'FontSize', 12);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Stats
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
[~, p, ci, stats] = ttest(s1, s2);
stars = starLabels(3);
text(1.5, ylims(2) - 0.3*yRange, sprintf('t(%d)=%.2f, p=%.3f %s', stats.df, stats.tstat, p, stars), ...
    'HorizontalAlignment', 'center', 'FontSize', 10, 'FontWeight', 'bold');

% Compute mean and SE
meanVals = [mean(s1) mean(s2)];
seVals   = [std(s1)/sqrt(length(s1)), std(s2)/sqrt(length(s2))];

% Plot SE bars
errorbar(x, meanVals, seVals, 'k', 'LineStyle', 'none', 'LineWidth', 2);

% Difference scores
diff = s1 - s2;
n = length(diff);

% Cohen's d
d = mean(diff) / std(diff);

fprintf('t(%d) = %.2f, p = %.3f, d = %.2f, 95%% CI [%.2f, %.2f]\n', ...
    stats.df, stats.tstat, p, d, ci(1), ci(2));