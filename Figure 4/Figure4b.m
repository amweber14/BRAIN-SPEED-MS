%% FIGURE 4B
% The script extracts and plots change in dynamic range (or slope) for each
% session. 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Load variables
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
load('BRAIN_SPEED_Training_Data_Compiled.mat')

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Setup 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
participants = [101:107, 109:111];
sessions = 3:5;  % your session numbers in `results`
offset = 0.15;
alpha = 0.05;  

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Calculate slopes
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
rangeSlopes = zeros(length(participants), length(sessions));
meanRangeSlopes = zeros(1, length(sessions));

for sIdx = 1:length(sessions)
    s = sessions(sIdx);

    firstVals = [];
    lastVals  = [];

    for pIdx = 1:length(participants)
        p = participants(pIdx);
        subj = sprintf('S%d', p);
        sessField = sprintf('Session_%d', s);

        % Get upper and lower for first and last
        upperFirst = results.(subj).(sessField).Block_1.firstUpperMean;
        upperLast  = results.(subj).(sessField).Block_3.lastUpperMean;
        lowerFirst = results.(subj).(sessField).Block_1.firstLowerMean;
        lowerLast  = results.(subj).(sessField).Block_3.lastLowerMean;

        if ~(isnan(upperFirst) || isnan(upperLast) || isnan(lowerFirst) || isnan(lowerLast))
            first = upperFirst - lowerFirst;
            last  = upperLast - lowerLast;

            rangeSlopes(pIdx, sIdx) = (last - first)/2;  % slope = change over session
            firstVals(end+1) = first;
            lastVals(end+1) = last;
        end
    end

    meanRangeSlopes(sIdx) = mean(rangeSlopes(:,sIdx));
    % Significance test for slope ≠ 0
    [~, p, ~, statsSlope] = ttest(rangeSlopes(:,sIdx), 0);
    p_vals(sIdx) = p;  % save p-value

    n = numel(rangeSlopes(:,sIdx));
    d = statsSlope.tstat / sqrt(n);   % Cohen's d

    fprintf('Session %d: t(%d) = %.3f, p = %.4f, Cohen''s d = %.3f\n', ...
        sIdx, statsSlope.df, statsSlope.tstat, p, d);

end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Plotting
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
sessionsFig = 1:length(sessions);
figure('Color','w'); hold on;

% Colors
rangeFaded = [0.7 0.7 0.7];  % gray for individual points
meanCol = [0 0 0];            % black for mean & SEM

% SEM
rangeSEMean = std(rangeSlopes) ./ sqrt(size(rangeSlopes,1));
yBuffer = 0.5;

% Dotted line at slope = 0
xline(0, '--k', 'LineWidth', 1);

for sIdx = 1:length(sessions)
    xVal = sessionsFig(sIdx);

    % Individual points
    scatter(rangeSlopes(:,sIdx), repmat(xVal, size(rangeSlopes(:,sIdx))), 50, ...
        'MarkerFaceColor', rangeFaded, 'MarkerEdgeColor', 'none');

    % Mean point
    scatter(meanRangeSlopes(sIdx), xVal, 100, 'MarkerFaceColor', meanCol, ...
        'MarkerEdgeColor', 'none', 'LineWidth', 1.5);

    % SEM line
    line([meanRangeSlopes(sIdx)-rangeSEMean(sIdx), meanRangeSlopes(sIdx)+rangeSEMean(sIdx)], ...
         [xVal, xVal], 'Color', meanCol, 'LineWidth', 1.5);

    % Significance test for slope ≠ 0
    [~, p] = ttest(rangeSlopes(:,sIdx), 0);
    if p < alpha
        if p < 0.001
            star = '***';
        elseif p < 0.01
            star = '**';
        else
            star = '*';
        end
        text(meanRangeSlopes(sIdx)+rangeSEMean(sIdx)+0.02, xVal, star, ...
            'Color', meanCol, 'FontSize', 12, 'HorizontalAlignment','left', 'FontWeight','bold');
    end
end

% Formatting
yticks(sessionsFig);
yticklabels({'S1','S2','S3'});
ylim([min(sessionsFig)-yBuffer, max(sessionsFig)+yBuffer]);
xlabel('Slope');
ylabel('Session');
title('Alpha Dynamic Range');
grid on;
set(gca,'YDir','reverse');