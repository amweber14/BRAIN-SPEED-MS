%% FIGURE 3F
% (IGS2 - IGS1) ./ (IGS2 + IGS1) averaged over P3, Pz, and P4
% 10-12 Hz band and the prestimulus window -300 to 0 ms

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Normalized difference per electrode, per participant
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
for i = 1:10
    nfb_ses002_IG_wavelet_results.P3.normdiff(:,:,i) = (nfb_ses002_IG_wavelet_results.P3.power(:,:,i) - nfb_ses002_IGS1_wavelet_results.P3.power(:,:,i)) ./ (nfb_ses002_IG_wavelet_results.P3.power(:,:,i) + nfb_ses002_IGS1_wavelet_results.P3.power(:,:,i));
    nfb_ses002_IG_wavelet_results.P4.normdiff(:,:,i) = (nfb_ses002_IG_wavelet_results.P4.power(:,:,i) - nfb_ses002_IGS1_wavelet_results.P4.power(:,:,i)) ./ (nfb_ses002_IG_wavelet_results.P4.power(:,:,i) + nfb_ses002_IGS1_wavelet_results.P4.power(:,:,i));
    nfb_ses002_IG_wavelet_results.Pz.normdiff(:,:,i) = (nfb_ses002_IG_wavelet_results.Pz.power(:,:,i) - nfb_ses002_IGS1_wavelet_results.Pz.power(:,:,i)) ./ (nfb_ses002_IG_wavelet_results.Pz.power(:,:,i) + nfb_ses002_IGS1_wavelet_results.Pz.power(:,:,i));

    control_ses002_IG_wavelet_results.P3.normdiff(:,:,i) = (control_ses002_IG_wavelet_results.P3.power(:,:,i) - control_ses002_IGS1_wavelet_results.P3.power(:,:,i)) ./ (control_ses002_IG_wavelet_results.P3.power(:,:,i) + control_ses002_IGS1_wavelet_results.P3.power(:,:,i));
    control_ses002_IG_wavelet_results.P4.normdiff(:,:,i) = (control_ses002_IG_wavelet_results.P4.power(:,:,i) - control_ses002_IGS1_wavelet_results.P4.power(:,:,i)) ./ (control_ses002_IG_wavelet_results.P4.power(:,:,i) + control_ses002_IGS1_wavelet_results.P4.power(:,:,i));
    control_ses002_IG_wavelet_results.Pz.normdiff(:,:,i) = (control_ses002_IG_wavelet_results.Pz.power(:,:,i) - control_ses002_IGS1_wavelet_results.Pz.power(:,:,i)) ./ (control_ses002_IG_wavelet_results.Pz.power(:,:,i) + control_ses002_IGS1_wavelet_results.Pz.power(:,:,i));
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Averaging across electrodes
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
for i = 1:10
    % NFB
    temp = cat(3, ...
        nfb_ses002_IG_wavelet_results.P3.normdiff(:,:,i), ...
        nfb_ses002_IG_wavelet_results.P4.normdiff(:,:,i), ...
        nfb_ses002_IG_wavelet_results.Pz.normdiff(:,:,i));
    nfb_normdiff_avg(:,:,i) = mean(temp,3);

    % Control
    temp = cat(3, ...
        control_ses002_IG_wavelet_results.P3.normdiff(:,:,i), ...
        control_ses002_IG_wavelet_results.P4.normdiff(:,:,i), ...
        control_ses002_IG_wavelet_results.Pz.normdiff(:,:,i));
    control_normdiff_avg(:,:,i) = mean(temp,3);
end

% Combining groups (participants 1-10 NFB, 11-20 control)
all_normdiff = cat(3, nfb_normdiff_avg, control_normdiff_avg);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Extracting frequency band and prestimulus time window of interest
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
freq_rows = (10:12) - 3;   % row 1 = 4 Hz

for i = 1:20
    normdiff_window(:,:,i) = all_normdiff(freq_rows,1350:1500,i); % 300ms to 0ms
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Averaging across time and frequency of interest
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
norm_diff_mean = squeeze(mean(mean(normdiff_window,1),2));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Plotting
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;
set(gcf, 'Color', 'w');

baseBlue = [0.2 0.7 0.9]; 

vals = norm_diff_mean;

lim = max(abs(vals)) * 1.3;
if lim == 0
    lim = 0.1;
end
ylims = [-lim lim];

hold on;
plot([0.5 1.5], [0 0], '--', 'Color', [0.4 0.4 0.4], 'LineWidth', 1); 
plot(ones(size(vals)), vals, 'o', 'Color', [baseBlue 0.35], 'MarkerFaceColor', baseBlue, 'MarkerEdgeColor', 'none', 'MarkerSize', 7); 
plot(1, mean(vals), 'ko', 'LineWidth', 2.5, 'MarkerFaceColor', 'k'); 

% Mean and standard error bar
errorbar(1, mean(vals), std(vals)/sqrt(length(vals)), 'k', 'LineStyle', 'none', 'LineWidth', 2);

xlim([0.5 1.5]); ylim(ylims);
xticks(1); xticklabels({' '});
ylabel('(IGS2 - IGS1) / (IGS2 + IGS1)');
set(gca, 'FontSize', 12);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Stats
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
[~, p, ci, stats] = ttest(vals);
if p < 0.001
    stars = '***';
elseif p < 0.01
    stars = '**';
elseif p < 0.05
    stars = '*';
else
    stars = 'n.s.';
end
text(1, ylims(2) - 0.12*(ylims(2)-ylims(1)), sprintf('t(%d)=%.2f, p=%.3f %s', stats.df, stats.tstat, p, stars), ...
    'HorizontalAlignment', 'center', 'FontSize', 10, 'FontWeight', 'bold');

% Cohen's d for a one-sample test
d = mean(vals) / std(vals);

fprintf('t(%d) = %.2f, p = %.3f, d = %.2f, 95%% CI [%.3f, %.3f]\n', ...
    stats.df, stats.tstat, p, d, ci(1), ci(2));
