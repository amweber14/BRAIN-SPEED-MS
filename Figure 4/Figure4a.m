%% FIGURE 4A
% This script extracts and plots alpha power dynamic range at the beginning 
% and end of each training session. 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Load variables
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
load('BRAIN_SPEED_Training_Data_Compiled.mat')

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Setup 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
participants = [101:107, 109:111];
sessions = 3:5;
pRange_sessions = [];

figure('Color','w'); 
hold on;
offset = 0.15;
xLabels = {};
xPos = 0;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Session Loop
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
for s = sessions
    xPos = xPos + 1;
    xLabels{end+1} = sprintf('S%d', s-2);

    rangeStart = [];
    rangeEnd   = [];
    for p = participants
        subj = sprintf('S%d', p);
        sessField = sprintf('Session_%d', s);

        % Calculate range
        upperStart = results.(subj).(sessField).Block_1.firstUpperMean;
        lowerStart = results.(subj).(sessField).Block_1.firstLowerMean;
        upperEnd   = results.(subj).(sessField).Block_3.lastUpperMean;
        lowerEnd   = results.(subj).(sessField).Block_3.lastLowerMean;

        if ~(isnan(upperStart) || isnan(lowerStart) || ...
             isnan(upperEnd)   || isnan(lowerEnd))

            startRange = upperStart - lowerStart;
            endRange   = upperEnd - lowerEnd;
            rangeStart(end+1) = startRange;
            rangeEnd(end+1)   = endRange;

            % Plotting individual participant line
            plot([xPos-offset xPos+offset], ...
                 [startRange endRange], '-o', ...
                 'Color',[0.5 0.5 0.5], ...
                 'MarkerFaceColor',[0.5 0.5 0.5]);
        end
    end

    % Mean and SE
    meanRange = [mean(rangeStart), mean(rangeEnd)];
    seRange = [ ...
        std(rangeStart)/sqrt(length(rangeStart)), ...
        std(rangeEnd)/sqrt(length(rangeEnd))];

    % Plotting mean and SE
    plot([xPos-offset xPos+offset], ...
         meanRange, '-o', ...
         'Color','k', ...
         'LineWidth',2, ...
         'MarkerFaceColor','k');

    errorbar(xPos-offset, meanRange(1), seRange(1), ...
        'Color','k','LineWidth',1.5);

    errorbar(xPos+offset, meanRange(2), seRange(2), ...
        'Color','k','LineWidth',1.5);

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %% Stats
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    [~, p, ci, stats] = ttest(rangeStart, rangeEnd);

    fprintf('Session %d raw p = %.4f\n', s-2, p);

    % Store p-value for FDR
    pRange_sessions(end+1) = p;

    % Difference scores
    diff = rangeEnd - rangeStart;
    n = length(diff);
    
    % Cohen's d for paired samples (mean difference / SD of differences)
    d = mean(diff) / std(diff);
    
    fprintf('t(%d) = %.2f, p = %.3f, d = %.2f', ...
        stats.df, stats.tstat, p, d);
        
end

% FDR correction
alpha = 0.05;
[p_sorted, idx] = sort(pRange_sessions);
m = length(p_sorted);
pRange_fdr = p_sorted .* m ./ (1:m);
for i = m-1:-1:1
    pRange_fdr(i) = min(pRange_fdr(i), pRange_fdr(i+1));
end
pRange_fdr(pRange_fdr > 1) = 1;
tmp = zeros(size(pRange_fdr));
tmp(idx) = pRange_fdr;
pRange_fdr = tmp;
hRange_fdr = pRange_fdr < alpha;

% Plotting significance 
for i = 1:length(sessions)
    if hRange_fdr(i)
        x1 = i - offset;
        x2 = i + offset;
        xCenter = mean([x1 x2]);
        y = 12 + i*0.4;
        gray = [0.4 0.4 0.4];
        plot([x1 x2], [y y], ...
            'Color',gray, ...
            'LineWidth',1.5);
        text(xCenter, y + 0.3, ...
            sprintf('* q=%.3f', pRange_fdr(i)), ...
            'Color',gray, ...
            'HorizontalAlignment','center', ...
            'FontWeight','bold');
    end
end

% Session 1 Block 1 vs Session 3 Block 3
rangeSess1 = [];
rangeSess3 = [];

for p = participants
    subj = sprintf('S%d', p);
    % Session 1
    u1 = results.(subj).Session_3.Block_1.firstUpperMean;
    l1 = results.(subj).Session_3.Block_1.firstLowerMean;
    % Session 3
    u3 = results.(subj).Session_5.Block_3.lastUpperMean;
    l3 = results.(subj).Session_5.Block_3.lastLowerMean;
    if ~(isnan(u1) || isnan(l1) || isnan(u3) || isnan(l3))
        rangeSess1(end+1) = u1 - l1;
        rangeSess3(end+1) = u3 - l3;
    end
end

[~, pLong, ci, stats] = ttest(rangeSess1, rangeSess3);

% Difference scores
diff = rangeSess3 - rangeSess1;
n = length(diff);

% Cohen's d for paired samples
d = mean(diff) / std(diff);

fprintf('t(%d) = %.2f, p = %.3f, d = %.2f', ...
    stats.df, stats.tstat, pLong, d);

% FDR
% Only one comparison here, so FDR = raw p
pLong_fdr = pLong;
hLong_fdr = pLong_fdr < alpha;

% Plotting longitudional significance
if hLong_fdr
    x1 = 1 - offset;
    x2 = 3 + offset;
    xCenter = mean([x1 x2]);
    y = 13.5;

    gray = [0.4 0.4 0.4];

    plot([x1 x2], [y y], ...
        'Color',gray, ...
        'LineWidth',1.5);

    text(xCenter, y + 0.3, ...
        sprintf('* p=%.3f', pLong_fdr), ...
        'Color',gray, ...
        'HorizontalAlignment','center', ...
        'FontWeight','bold');
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Formatting
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
xticks(1:length(sessions));
xticklabels(xLabels);
xlim([0.5 length(sessions)+0.5]);
ylim([1 14]);

xlabel('Session');
ylabel('Alpha Power Range (dB)');
title('Alpha Power Dynamic Range: Beginning vs End');

grid on;

plot(nan,nan,'-o', ...
    'Color','k', ...
    'MarkerFaceColor','k');

legend('Range');