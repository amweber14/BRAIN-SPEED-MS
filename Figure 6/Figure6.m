%% FIGURE 6
% This script plots ERP modulation at baseline and post training period for
% the neurofeedback and control groups. 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Load variables
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
IGS1_SES002_correct_peak_avg
IGS2_SES002_correct_peak_avg

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Data prep
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Session 2 (baseline)
% s1 = stimulus 1 (ignore)
% s2 = stimulus 2 (remembered)
s1_002 = IGS1_SES002_correct_peak_avg(:);
s2_002 = IGS2_SES002_correct_peak_avg(:);

badRows_002 = any(isnan(s1_002) | s1_002 >= 0, 2) | any(isnan(s2_002) | s2_002 >= 0, 2);

s1_002(badRows_002, :) = NaN;
s2_002(badRows_002, :) = NaN;

% Session 6 (post)
s1_006 = IGS1_SES006_correct_peak_avg(:);
s2_006 = IGS2_SES006_correct_peak_avg(:);

badRows_006 = any(isnan(s1_006) | s1_006 >= 0, 2) | any(isnan(s2_006) | s2_006 >= 0, 2);

s1_006(badRows_006, :) = NaN;
s2_006(badRows_006, :) = NaN;

% Saving in a table
p2p_pre_and_post = table();

p2p_pre_and_post.S1_002 = s1_002;
p2p_pre_and_post.S2_002 = s2_002;
p2p_pre_and_post.S1_006 = s1_006;
p2p_pre_and_post.S2_006 = s2_006;

p2p_pre_and_post = abs(p2p_pre_and_post);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Calculating modulation
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
p2p_pre_and_post.modulation_002 = (p2p_pre_and_post.S2_002 - p2p_pre_and_post.S1_002) ./ (p2p_pre_and_post.S2_002 + p2p_pre_and_post.S1_002);
p2p_pre_and_post.modulation_006 = (p2p_pre_and_post.S2_006 - p2p_pre_and_post.S1_006) ./ (p2p_pre_and_post.S2_006 + p2p_pre_and_post.S1_006);

nanRows = isnan(p2p_pre_and_post.modulation_002) | ...
          isnan(p2p_pre_and_post.modulation_006);

p2p_pre_and_post.modulation_002(nanRows) = NaN;
p2p_pre_and_post.modulation_006(nanRows) = NaN;

nfb_ses002_mean = mean(p2p_pre_and_post.modulation_002(1:10),'omitnan');
control_ses002_mean = mean(p2p_pre_and_post.modulation_002(11:20),'omitnan');
nfb_ses002_sd = std(p2p_pre_and_post.modulation_002(1:10),'omitnan');
control_ses002_sd = std(p2p_pre_and_post.modulation_002(11:20),'omitnan');

nfb_ses006_mean = mean(p2p_pre_and_post.modulation_006(1:10),'omitnan');
control_ses006_mean = mean(p2p_pre_and_post.modulation_006(11:20),'omitnan');
nfb_ses006_sd = std(p2p_pre_and_post.modulation_006(1:10),'omitnan');
control_ses006_sd = std(p2p_pre_and_post.modulation_006(11:20),'omitnan');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Stats
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
[~, p_nfb, ~, stats_nfb] = ttest(p2p_pre_and_post.modulation_002(1:10), p2p_pre_and_post.modulation_006(1:10));
[~, p_control, ~, stats_control] = ttest(p2p_pre_and_post.modulation_002(11:20), p2p_pre_and_post.modulation_006(11:20));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Plotting training group
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
subplot(1,2,1)
set(gcf, 'Color', 'w');

n = 20; % number of colors
baseBlue = [0.2 0.7 0.9]; 

% Create a matrix where every row is the same blue
colors = repmat(baseBlue, n, 1); % Can be changed so that each participant is a different color

x = [1 2];

% Determine global y-axis limits
allVals = [p2p_pre_and_post.modulation_002(:); p2p_pre_and_post.modulation_006(:)];
yMin = min(allVals);
yMax = max(allVals);
yRange = yMax - yMin;
ylims = [yMin - 0.1*yRange, yMax + 0.25*yRange]; % extra top padding for text

% Helper function for p-value stars
getStars = @(p) ...
    (p < 0.001) * 1 + (p >= 0.001 & p < 0.01) * 2 + ...
    (p >= 0.01 & p < 0.05) * 3 + (p >= 0.05) * 4;
starLabels = ["***", "**", "*", "n.s."];

hold on;
for i = 1:10
    plot(x, [p2p_pre_and_post.modulation_002(i) p2p_pre_and_post.modulation_006(i)], '-', 'Color', [colors(i,:) 0.35], 'LineWidth', 1); % faint individual lines
    plot(x, [p2p_pre_and_post.modulation_002(i) p2p_pre_and_post.modulation_006(i)], 'o', 'Color', [colors(i,:) 0.35], 'MarkerFaceColor', colors(i,:), 'MarkerEdgeColor','none');
end
plot(x, [nfb_ses002_mean nfb_ses006_mean], '-ko', 'LineWidth', 2.5, 'MarkerFaceColor', 'k'); % bold mean line
xlim([0.5 2.5]); ylim(ylims);
xticks([1 2]); xticklabels({'Pre','Post'});
ylabel('Amplitude (\muV)'); title('NFB');
set(gca, 'FontSize', 12);

[~, p, ~, stats] = ttest(p2p_pre_and_post.modulation_002(1:10), p2p_pre_and_post.modulation_006(1:10));
stars = starLabels(getStars(p));
text(1.5, ylims(2) - 0.05*yRange, sprintf('t(%d)=%.2f, p=%.3f %s', stats.df, stats.tstat, p, stars), ...
    'HorizontalAlignment', 'center', 'FontSize', 10, 'FontWeight', 'bold');

% Compute mean and SE
meanVals = [nfb_ses002_mean nfb_ses006_mean];
seVals = [ ...
    std(p2p_pre_and_post.modulation_002(1:10), 'omitnan') / ...
        sqrt(sum(~isnan(p2p_pre_and_post.modulation_002(1:10)))), ...
    std(p2p_pre_and_post.modulation_006(1:10), 'omitnan') / ...
        sqrt(sum(~isnan(p2p_pre_and_post.modulation_006(1:10))))
];
hold on

% Plot SE bars
errorbar(x, meanVals, seVals, 'k', 'LineStyle', 'none', 'LineWidth', 2);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Plotting control group
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
subplot(1,2,2)
set(gcf, 'Color', 'w');

n = 20;
baseBlue = [0.2 0.7 0.9];

colors = repmat(baseBlue, n, 1);

% Shared x positions
x = [1 2];

% Determine global y-axis limits
allVals = [p2p_pre_and_post.modulation_002(:); p2p_pre_and_post.modulation_006(:)];
yMin = min(allVals);
yMax = max(allVals);
yRange = yMax - yMin;
ylims = [yMin - 0.1*yRange, yMax + 0.25*yRange]; % extra top padding for text

% Helper function for p-value stars
getStars = @(p) ...
    (p < 0.001) * 1 + (p >= 0.001 & p < 0.01) * 2 + ...
    (p >= 0.01 & p < 0.05) * 3 + (p >= 0.05) * 4;
starLabels = ["***", "**", "*", "n.s."];

hold on;
for i = 11:20
    plot(x, [p2p_pre_and_post.modulation_002(i) p2p_pre_and_post.modulation_006(i)], '-', 'Color', [colors(i,:) 0.35], 'LineWidth', 1); % faint individual lines
    plot(x, [p2p_pre_and_post.modulation_002(i) p2p_pre_and_post.modulation_006(i)], 'o', 'Color', [colors(i,:) 0.35], 'MarkerFaceColor', colors(i,:), 'MarkerEdgeColor','none');
end
plot(x, [control_ses002_mean control_ses006_mean], '-ko', 'LineWidth', 2.5, 'MarkerFaceColor', 'k'); % bold mean line
xlim([0.5 2.5]); ylim(ylims);
xticks([1 2]); xticklabels({'Pre','Post'});
ylabel('Amplitude (\muV)'); title('Control');
set(gca, 'FontSize', 12);

[~, p, ~, stats] = ttest(p2p_pre_and_post.modulation_002(11:20), p2p_pre_and_post.modulation_006(11:20));
stars = starLabels(getStars(p));
text(1.5, ylims(2) - 0.05*yRange, sprintf('t(%d)=%.2f, p=%.3f %s', stats.df, stats.tstat, p, stars), ...
    'HorizontalAlignment', 'center', 'FontSize', 10, 'FontWeight', 'bold');

% Compute mean and standard error
meanVals = [control_ses002_mean control_ses006_mean];
seVals = [ ...
    std(p2p_pre_and_post.modulation_002(11:20), 'omitnan') / ...
        sqrt(sum(~isnan(p2p_pre_and_post.modulation_002(11:20)))), ...
    std(p2p_pre_and_post.modulation_006(11:20), 'omitnan') / ...
        sqrt(sum(~isnan(p2p_pre_and_post.modulation_006(11:20))))
];
hold on

% Plot SE bars
errorbar(x, meanVals, seVals, 'k', 'LineStyle', 'none', 'LineWidth', 2);

sgtitle("N200 Amplitude: To-be-ignored stimulus pre vs. post training (P3, Pz, and P4)")