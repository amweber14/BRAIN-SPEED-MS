%% FIGURE 7
% This script plots the difference in alpha modulation (normalized difference 
% between IGS1 and IGS2) between pre and post training period. 
% This script also plots prestimulus alpha power modulation (using IAPF) per 
% participant for pre and post training period. 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Load variables
load('nfb_SES002_waveletResults.mat')
load('control_SES002_waveletResults.mat')
load('nfb_SES006_waveletResults.mat')
load('control_SES006_waveletResults.mat')

nfb_group_IAPF  = [];
cont_group_IAPF = [];

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Calculate difference between IGS1 and IGS2 and normalize by the sum.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Session 2
nfb_ses002_diff.P3.diff = (nfb_ses002_IG_wavelet_results.P3.power - nfb_ses002_IGS1_wavelet_results.P3.power) ./ ...
                           (nfb_ses002_IG_wavelet_results.P3.power + nfb_ses002_IGS1_wavelet_results.P3.power);

nfb_ses002_diff.P4.diff = (nfb_ses002_IG_wavelet_results.P4.power - nfb_ses002_IGS1_wavelet_results.P4.power) ./ ...
                           (nfb_ses002_IG_wavelet_results.P4.power + nfb_ses002_IGS1_wavelet_results.P4.power);

nfb_ses002_diff.Pz.diff = (nfb_ses002_IG_wavelet_results.Pz.power - nfb_ses002_IGS1_wavelet_results.Pz.power) ./ ...
                           (nfb_ses002_IG_wavelet_results.Pz.power + nfb_ses002_IGS1_wavelet_results.Pz.power);

control_ses002_diff.P3.diff = (control_ses002_IG_wavelet_results.P3.power - control_ses002_IGS1_wavelet_results.P3.power) ./ ...
                               (control_ses002_IG_wavelet_results.P3.power + control_ses002_IGS1_wavelet_results.P3.power);

control_ses002_diff.P4.diff = (control_ses002_IG_wavelet_results.P4.power - control_ses002_IGS1_wavelet_results.P4.power) ./ ...
                               (control_ses002_IG_wavelet_results.P4.power + control_ses002_IGS1_wavelet_results.P4.power);

control_ses002_diff.Pz.diff = (control_ses002_IG_wavelet_results.Pz.power - control_ses002_IGS1_wavelet_results.Pz.power) ./ ...
                               (control_ses002_IG_wavelet_results.Pz.power + control_ses002_IGS1_wavelet_results.Pz.power);

% Session 6
nfb_ses006_diff.P3.diff = (nfb_ses006_IG_wavelet_results.P3.power - nfb_ses006_IGS1_wavelet_results.P3.power) ./ ...
                           (nfb_ses006_IG_wavelet_results.P3.power + nfb_ses006_IGS1_wavelet_results.P3.power);

nfb_ses006_diff.P4.diff = (nfb_ses006_IG_wavelet_results.P4.power - nfb_ses006_IGS1_wavelet_results.P4.power) ./ ...
                           (nfb_ses006_IG_wavelet_results.P4.power + nfb_ses006_IGS1_wavelet_results.P4.power);

nfb_ses006_diff.Pz.diff = (nfb_ses006_IG_wavelet_results.Pz.power - nfb_ses006_IGS1_wavelet_results.Pz.power) ./ ...
                           (nfb_ses006_IG_wavelet_results.Pz.power + nfb_ses006_IGS1_wavelet_results.Pz.power);

control_ses006_diff.P3.diff = (control_ses006_IG_wavelet_results.P3.power - control_ses006_IGS1_wavelet_results.P3.power) ./ ...
                               (control_ses006_IG_wavelet_results.P3.power + control_ses006_IGS1_wavelet_results.P3.power);

control_ses006_diff.P4.diff = (control_ses006_IG_wavelet_results.P4.power - control_ses006_IGS1_wavelet_results.P4.power) ./ ...
                               (control_ses006_IG_wavelet_results.P4.power + control_ses006_IGS1_wavelet_results.P4.power);

control_ses006_diff.Pz.diff = (control_ses006_IG_wavelet_results.Pz.power - control_ses006_IGS1_wavelet_results.Pz.power) ./ ...
                               (control_ses006_IG_wavelet_results.Pz.power + control_ses006_IGS1_wavelet_results.Pz.power);


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Center around IAPF
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% IAPF for each group in participant order
nfb_group_IAPF = nfb_group_IAPF - 3;
cont_group_IAPF = cont_group_IAPF - 3;

for i = 1:10

    % NFB Session 2
    nfb_ses002_diff.P3.centered(:,:,i) = nfb_ses002_diff.P3.diff(nfb_group_IAPF(i)-4:nfb_group_IAPF(i)+4,:,i);
    nfb_ses002_diff.P4.centered(:,:,i) = nfb_ses002_diff.P4.diff(nfb_group_IAPF(i)-4:nfb_group_IAPF(i)+4,:,i);
    nfb_ses002_diff.Pz.centered(:,:,i) = nfb_ses002_diff.Pz.diff(nfb_group_IAPF(i)-4:nfb_group_IAPF(i)+4,:,i);

    % NFB Session 6
    nfb_ses006_diff.P3.centered(:,:,i) = nfb_ses006_diff.P3.diff(nfb_group_IAPF(i)-4:nfb_group_IAPF(i)+4,:,i);
    nfb_ses006_diff.P4.centered(:,:,i) = nfb_ses006_diff.P4.diff(nfb_group_IAPF(i)-4:nfb_group_IAPF(i)+4,:,i);
    nfb_ses006_diff.Pz.centered(:,:,i) = nfb_ses006_diff.Pz.diff(nfb_group_IAPF(i)-4:nfb_group_IAPF(i)+4,:,i);

    % Control Session 2
    control_ses002_diff.P3.centered(:,:,i) = control_ses002_diff.P3.diff(cont_group_IAPF(i)-4:cont_group_IAPF(i)+4,:,i);
    control_ses002_diff.P4.centered(:,:,i) = control_ses002_diff.P4.diff(cont_group_IAPF(i)-4:cont_group_IAPF(i)+4,:,i);
    control_ses002_diff.Pz.centered(:,:,i) = control_ses002_diff.Pz.diff(cont_group_IAPF(i)-4:cont_group_IAPF(i)+4,:,i);

    % Control Session 6
    control_ses006_diff.P3.centered(:,:,i) = control_ses006_diff.P3.diff(cont_group_IAPF(i)-4:cont_group_IAPF(i)+4,:,i);
    control_ses006_diff.P4.centered(:,:,i) = control_ses006_diff.P4.diff(cont_group_IAPF(i)-4:cont_group_IAPF(i)+4,:,i);
    control_ses006_diff.Pz.centered(:,:,i) = control_ses006_diff.Pz.diff(cont_group_IAPF(i)-4:cont_group_IAPF(i)+4,:,i);

end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Averaging across electrodes & calculating differences between sessions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
for i = 1:10

    % NFB Session 2
    nfb_avg_002(:,:,i) = mean(cat(3, ...
        nfb_ses002_diff.P3.centered(:,:,i), ...
        nfb_ses002_diff.P4.centered(:,:,i), ...
        nfb_ses002_diff.Pz.centered(:,:,i)), 3);

    % NFB Session 6
    nfb_avg_006(:,:,i) = mean(cat(3, ...
        nfb_ses006_diff.P3.centered(:,:,i), ...
        nfb_ses006_diff.P4.centered(:,:,i), ...
        nfb_ses006_diff.Pz.centered(:,:,i)), 3);

    % Coontrol Session 2
    control_avg_002(:,:,i) = mean(cat(3, ...
        control_ses002_diff.P3.centered(:,:,i), ...
        control_ses002_diff.P4.centered(:,:,i), ...
        control_ses002_diff.Pz.centered(:,:,i)), 3);

    % Control Session 6
    control_avg_006(:,:,i) = mean(cat(3, ...
        control_ses006_diff.P3.centered(:,:,i), ...
        control_ses006_diff.P4.centered(:,:,i), ...
        control_ses006_diff.Pz.centered(:,:,i)), 3);

end

% Within subject difference between sessions 2 and 6
nfb_subject_diff    = nfb_avg_006 - nfb_avg_002;
control_subject_diff = control_avg_006 - control_avg_002;

% Average difference across participants
ses_diff_nfb   = mean(nfb_subject_diff, 3);
ses_diff_ctrl  = mean(control_subject_diff, 3);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Plotting
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
time_data_centered = -1:1/500:1;
time_data_centered(end) = [];
freqs = -4:4;

% NFB
figure;
imagesc(time_data_centered, freqs, ses_diff_nfb(:,1000:2000)); 

set(gca, 'ydir', 'normal');
colormap('jet');
clim([-0.2 0.2])

xlim([-0.5 0.5]);
ylim([-4 4]);

yticks([-4 -2 0 2 4]);
yticklabels({'IAPF-4','IAPF-2','IAPF','IAPF+2','IAPF+4'});

xlabel('Time (s)');
title('NFB: Pre vs. Post Training Period Alpha Modulation');

cb = colorbar;
cb.Label.String = '(IGS2 - IGS1) / (IGS2 + IGS1)';

set(gcf, 'Color', 'w');

hold on
rectangle('Position', [-0.4, -1.5, 0.4, 3], ...
          'EdgeColor', 'k', 'LineWidth', 2);

% Control
figure;
imagesc(time_data_centered, freqs, ses_diff_ctrl(:,1000:2000));

set(gca, 'ydir', 'normal');
colormap('jet');
clim([-0.2 0.2])

xlim([-0.5 0.5]);
ylim([-4 4]);

yticks([-4 -2 0 2 4]);
yticklabels({'IAPF-4','IAPF-2','IAPF','IAPF+2','IAPF+4'});

xlabel('Time (s)');
title('Control: Pre vs. Post Training Period Alpha Modulation');

cb = colorbar;
cb.Label.String = '(IGS2 - IGS1) / (IGS2 + IGS1)';

set(gcf, 'Color', 'w');

hold on
rectangle('Position', [-0.4, -1.5, 0.4, 3], ...
          'EdgeColor', 'k', 'LineWidth', 2);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Average across time and freqs of interest
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
nfb_002 = squeeze(mean(mean(nfb_avg_002(4:6,1300:1500,:),1),2));
nfb_006 = squeeze(mean(mean(nfb_avg_006(4:6,1300:1500,:),1),2));

ctrl_002 = squeeze(mean(mean(control_avg_002(4:6,1300:1500,:),1),2));
ctrl_006 = squeeze(mean(mean(control_avg_006(4:6,1300:1500,:),1),2));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Plotting
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% NFB
figure;
set(gcf,'Color','w');

s1 = nfb_002;
s2 = nfb_006;

n = length(s1);
colors = repmat([0.2 0.7 0.9], n, 1);
x = [1 2];

hold on;

for i = 1:n
    plot(x, [s1(i) s2(i)], '-', 'Color', [colors(i,:) 0.35], 'LineWidth', 1);
    plot(x, [s1(i) s2(i)], 'o', 'Color', [colors(i,:) 0.35], ...
        'MarkerFaceColor', colors(i,:), 'MarkerEdgeColor','none');
end

plot(x, [mean(s1) mean(s2)], '-ko', 'LineWidth', 2.5, 'MarkerFaceColor','k');

[~, p, ~, stats] = ttest(s1, s2);

if p < 0.001
    stars = '***';
elseif p < 0.01
    stars = '**';
elseif p < 0.05
    stars = '*';
else
    stars = 'n.s.';
end

text(1.5, max([s1; s2]), ...
    sprintf('t(%d)=%.2f, p=%.3f %s', stats.df, stats.tstat, p, stars), ...
    'HorizontalAlignment','center','FontWeight','bold');

se = [std(s1)/sqrt(n), std(s2)/sqrt(n)];
errorbar(x, [mean(s1) mean(s2)], se, 'k', 'LineStyle','none', 'LineWidth',2);

xlim([0.5 2.5]);
xticks([1 2]); xticklabels({'Pre','Post'});
ylabel('(IGS2 - IGS1) / (IGS2 + IGS1)');
title('NFB: Pre-stimulus Alpha Modulation Pre vs. Post Training Period');
set(gca,'FontSize',12);

% Control
figure;
set(gcf,'Color','w');

s1 = ctrl_002;
s2 = ctrl_006;

n = length(s1);
colors = repmat([0.2 0.7 0.9], n, 1);

hold on;

for i = 1:n
    plot(x, [s1(i) s2(i)], '-', 'Color', [colors(i,:) 0.35], 'LineWidth', 1);
    plot(x, [s1(i) s2(i)], 'o', 'Color', [colors(i,:) 0.35], ...
        'MarkerFaceColor', colors(i,:), 'MarkerEdgeColor','none');
end

plot(x, [mean(s1) mean(s2)], '-ko', 'LineWidth', 2.5, 'MarkerFaceColor','k');

[~, p, ~, stats] = ttest(s1, s2);

if p < 0.001
    stars = '***';
elseif p < 0.01
    stars = '**';
elseif p < 0.05
    stars = '*';
else
    stars = 'n.s.';
end

text(1.5, max([s1; s2]), ...
    sprintf('t(%d)=%.2f, p=%.3f %s', stats.df, stats.tstat, p, stars), ...
    'HorizontalAlignment','center','FontWeight','bold');

se = [std(s1)/sqrt(n), std(s2)/sqrt(n)];
errorbar(x, [mean(s1) mean(s2)], se, 'k', 'LineStyle','none', 'LineWidth',2);

xlim([0.5 2.5]);
xticks([1 2]); xticklabels({'Pre','Post'});
ylabel('(IGS2 - IGS1) / (IGS2 + IGS1)');
title('Control: Pre-stimulus Alpha Modulation Pre vs. Post Training Period');
set(gca,'FontSize',12);

