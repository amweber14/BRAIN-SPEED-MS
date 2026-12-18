%% FIGURE 5A
% This script extracts and plots alpha power for up-regulation and down-regulation 
% trials separately at the beginning and end of each training session. 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Load variables
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
load('BRAIN_SPEED_Training_Data_Compiled.mat')

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Setup 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
participants = [101:107, 109:111];
sessions = 3:5;

figure('Color','w'); 
hold on;
offset = 0.15;
xLabels = {};
xPos = 0;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Session Loop
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
pUpper_sessions = [];
pLower_sessions = [];

for s = sessions
    xPos = xPos + 1;
    xLabels{end+1} = sprintf('S%d', s-2);

    upperFirstBlock1 = [];
    upperLastBlock3  = [];
    lowerFirstBlock1 = [];
    lowerLastBlock3  = [];
    for p = participants
        subj = sprintf('S%d', p);
        sessField = sprintf('Session_%d', s);

        % Up-regulation
        valFirst = results.(subj).(sessField).Block_1.firstUpperMean;
        valLast  = results.(subj).(sessField).Block_3.lastUpperMean;

        if ~(isnan(valFirst) || isnan(valLast))
            upperFirstBlock1(end+1) = valFirst;
            upperLastBlock3(end+1)  = valLast;

            % Plotting individual participant line
            plot([xPos-offset xPos+offset], ...
                 [valFirst valLast], '-o', ...
                 'Color',[0.6 0.8 1], ...
                 'MarkerFaceColor',[0.6 0.8 1]);
        end

        % Down-regulation
        valFirst = results.(subj).(sessField).Block_1.firstLowerMean;
        valLast  = results.(subj).(sessField).Block_3.lastLowerMean;

        if ~(isnan(valFirst) || isnan(valLast))
            lowerFirstBlock1(end+1) = valFirst;
            lowerLastBlock3(end+1)  = valLast;

            % Individual participant line
            plot([xPos-offset xPos+offset], ...
                 [valFirst valLast], '-o', ...
                 'Color',[1 0.8 0.6], ...
                 'MarkerFaceColor',[1 0.8 0.6]);
        end
    end

    % Mean and SE
    upperMean = [mean(upperFirstBlock1), mean(upperLastBlock3)];
    upperSE   = [std(upperFirstBlock1)/sqrt(length(upperFirstBlock1)), ...
                 std(upperLastBlock3)/sqrt(length(upperLastBlock3))];

    lowerMean = [mean(lowerFirstBlock1), mean(lowerLastBlock3)];
    lowerSE   = [std(lowerFirstBlock1)/sqrt(length(lowerFirstBlock1)), ...
                 std(lowerLastBlock3)/sqrt(length(lowerLastBlock3))];

    plot([xPos-offset xPos+offset], ...
         upperMean, '-o', ...
         'Color','b', ...
         'LineWidth',2, ...
         'MarkerFaceColor','b');

    plot([xPos-offset xPos+offset], ...
         lowerMean, '-o', ...
         'Color',[1 0.5 0], ...
         'LineWidth',2, ...
         'MarkerFaceColor',[1 0.5 0]);

    errorbar(xPos-offset, upperMean(1), upperSE(1), ...
        'Color','b','LineWidth',1.5);

    errorbar(xPos+offset, upperMean(2), upperSE(2), ...
        'Color','b','LineWidth',1.5);

    errorbar(xPos-offset, lowerMean(1), lowerSE(1), ...
        'Color',[1 0.5 0],'LineWidth',1.5);

    errorbar(xPos+offset, lowerMean(2), lowerSE(2), ...
        'Color',[1 0.5 0],'LineWidth',1.5);

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %% Stats
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    [~, pU, ~, statsU] = ttest(upperFirstBlock1, upperLastBlock3);
    [~, pL, ~, statsL] = ttest(lowerFirstBlock1, lowerLastBlock3);

    % Store p-values for FDR
    pUpper_sessions(end+1) = pU;
    pLower_sessions(end+1) = pL;

    % Difference scores
    diff = upperLastBlock3 - upperFirstBlock1;
    n = length(diff);
    
    % Cohen's d for paired samples (mean difference / SD of differences)
    d = mean(diff) / std(diff);
    
    fprintf('t(%d) = %.2f, p = %.3f, d = %.2f', ...
        statsU.df, statsU.tstat, pU, d);

end

% FDR correction
alpha = 0.05;
[pUpper_sorted, idxU] = sort(pUpper_sessions);
mU = length(pUpper_sorted);
pUpper_fdr = pUpper_sorted .* mU ./ (1:mU);
for i = mU-1:-1:1
    pUpper_fdr(i) = min(pUpper_fdr(i), pUpper_fdr(i+1));
end
pUpper_fdr(pUpper_fdr > 1) = 1;
tmp = zeros(size(pUpper_fdr));
tmp(idxU) = pUpper_fdr;
pUpper_fdr = tmp;
hUpper_fdr = pUpper_fdr < alpha;


[pLower_sorted, idxL] = sort(pLower_sessions);
mL = length(pLower_sorted);
pLower_fdr = pLower_sorted .* mL ./ (1:mL);
for i = mL-1:-1:1
    pLower_fdr(i) = min(pLower_fdr(i), pLower_fdr(i+1));
end
pLower_fdr(pLower_fdr > 1) = 1;
tmp = zeros(size(pLower_fdr));
tmp(idxL) = pLower_fdr;
pLower_fdr = tmp;
hLower_fdr = pLower_fdr < alpha;

% Plotting significance
for i = 1:length(sessions)
    x1 = i - offset;
    x2 = i + offset;
    xCenter = mean([x1 x2]);
    y_upper = 65 + i*0.5;
    y_lower = 44 - i*0.5;

    % Up-regulation
    if hUpper_fdr(i)
        plot([x1 x2], [y_upper-5 y_upper-5], ...
            'Color','b','LineWidth',1.5);

        text(xCenter, y_upper - 4.5, ...
            sprintf('* p=%.3f', pUpper_fdr(i)), ...
            'Color','b', ...
            'HorizontalAlignment','center', ...
            'FontWeight','bold');
    end

    % Down-regulation
    if hLower_fdr(i)
        plot([x1 x2], [y_lower y_lower], ...
            'Color',[1 0.5 0], ...
            'LineWidth',1.5);

        text(xCenter, y_lower - 0.3, ...
            sprintf('* q=%.3f', pLower_fdr(i)), ...
            'Color',[1 0.5 0], ...
            'HorizontalAlignment','center', ...
            'FontWeight','bold');
    end
end

% Session 1 Block 1 vs Session 3 Block 3
upperSess1 = [];
upperSess3 = [];

lowerSess1 = [];
lowerSess3 = [];

for p = participants
    subj = sprintf('S%d', p);

    % Up-regulation
    valSess1 = results.(subj).Session_3.Block_1.firstUpperMean;
    valSess3 = results.(subj).Session_5.Block_3.lastUpperMean;

    upperSess1(end+1) = valSess1;
    upperSess3(end+1) = valSess3;

    % Down-regulation
    valSess1 = results.(subj).Session_3.Block_1.firstLowerMean;
    valSess3 = results.(subj).Session_5.Block_3.lastLowerMean;

    lowerSess1(end+1) = valSess1;
    lowerSess3(end+1) = valSess3;

end

[~, pU_long, ~, statsU_long] = ttest(upperSess1, upperSess3);
[~, pL_long] = ttest(lowerSess1, lowerSess3);

% Difference scores
diff = upperSess3 - upperSess1;
n = length(diff);

% Cohen's d for paired samples (mean difference / SD of differences)
d = mean(diff,'omitnan') / std(diff,'omitnan');

fprintf('t(%d) = %.2f, p = %.3f, d = %.2f', ...
    statsU_long.df, statsU_long.tstat, pU_long, d);

% FDR
pOverall = [pU_long pL_long];
[p_sorted, idx] = sort(pOverall);
m = length(p_sorted);
p_fdr = p_sorted .* m ./ (1:m);

for i = m-1:-1:1
    p_fdr(i) = min(p_fdr(i), p_fdr(i+1));
end

p_fdr(p_fdr > 1) = 1;
tmp = zeros(size(p_fdr));
tmp(idx) = p_fdr;
p_fdr = tmp;
hOverall_fdr = p_fdr < alpha;

% Plotting longitudional significance
x1 = 1 - offset;
x2 = 3 + offset;
xCenter = mean([x1 x2]);

y_upper = 66;
y_lower = 64.5;

% Up-regulation
if hOverall_fdr(1)
    plot([x1 x2], [y_upper y_upper], ...
        'Color','b','LineWidth',1.5);

    text(xCenter, y_upper + 0.5, ...
        sprintf('* p=%.3f', p_fdr(1)), ...
        'Color','b', ...
        'HorizontalAlignment','center', ...
        'FontWeight','bold');
end

% Down-regulation
if hOverall_fdr(2)
    plot([x1 x2], [y_lower y_lower], ...
        'Color',[1 0.5 0], ...
        'LineWidth',1.5);

    text(xCenter, y_lower + 0.5, ...
        sprintf('* p=%.3f', p_fdr(2)), ...
        'Color',[1 0.5 0], ...
        'HorizontalAlignment','center', ...
        'FontWeight','bold');
else

    plot([x1 x2], [y_lower y_lower], ...
        'Color',[1 0.5 0], ...
        'LineWidth',1.5);

    text(xCenter, y_lower + 0.5, ...
        'n.s.', ...
        'Color',[1 0.5 0], ...
        'HorizontalAlignment','center', ...
        'FontWeight','bold');
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Formatting
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
xticks(1:length(sessions));
xticklabels(xLabels);

xlim([0.5 length(sessions)+0.5]);

xlabel('Session');
ylabel('Alpha Power (dB)');

title('Upper (blue) and lower (orange) alpha modulation');

grid on;

ylim([44 67]);

plot(nan,nan,'-o', ...
    'Color','b', ...
    'MarkerFaceColor','b');

plot(nan,nan,'-o', ...
    'Color',[1 0.5 0], ...
    'MarkerFaceColor',[1 0.5 0]);

legend('Up-regulation','Down-regulation');