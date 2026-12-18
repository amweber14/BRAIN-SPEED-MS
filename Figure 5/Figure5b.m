%% FIGURE 5B
% The script extracts and plots slope of up-regulation and down-regulation
% for each session. 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Load variables
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
load('BRAIN_SPEED_Training_Data_Compiled.mat')

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Setup 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
participants = [101:107, 109:111];
sessions = 3:5;
offset = 0.15;  

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Calculate slopes
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Initialize arrays to store slopes
upperSlopes = zeros(length(participants), length(sessions));
lowerSlopes = zeros(length(participants), length(sessions));
meanUpperSlopes = zeros(1, length(sessions));
meanLowerSlopes = zeros(1, length(sessions));

for sIdx = 1:length(sessions)
    s = sessions(sIdx);

    upperFirstBlock1 = [];
    upperLastBlock3  = [];
    lowerFirstBlock1 = [];
    lowerLastBlock3  = [];

    for pIdx = 1:length(participants)
        p = participants(pIdx);
        subj = sprintf('S%d', p);
        sessField = sprintf('Session_%d', s);

        % Up-regulation
        valFirst = results.(subj).(sessField).Block_1.firstUpperMean;
        valLast  = results.(subj).(sessField).Block_3.lastUpperMean;
        if ~(isnan(valFirst) || isnan(valLast))
            upperFirstBlock1(end+1) = valFirst;
            upperLastBlock3(end+1)  = valLast;

            % Compute slope
            upperSlopes(pIdx, sIdx) = (valLast - valFirst)/2;  % simple slope
        end

        % Down-regulation
        valFirst = results.(subj).(sessField).Block_1.firstLowerMean;
        valLast  = results.(subj).(sessField).Block_3.lastLowerMean;
        if ~(isnan(valFirst) || isnan(valLast))
            lowerFirstBlock1(end+1) = valFirst;
            lowerLastBlock3(end+1)  = valLast;

            % Compute slope
            lowerSlopes(pIdx, sIdx) = (valLast - valFirst)/2;
        end
    end

    % Mean slopes
    meanUpperSlopes(sIdx) = mean(upperSlopes(:,sIdx));
    meanLowerSlopes(sIdx) = mean(lowerSlopes(:,sIdx));
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Plotting
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
sessions = 1:3; 
alpha = 0.05; 

figure('Color','w');

% Colors
upperCol = [0 0 1];
lowerCol = [1 0.5 0];
upperFaded = [0.6 0.8 1];
lowerFaded = [1 0.8 0.6];

% SEM
upperSEMean = std(upperSlopes) ./ sqrt(size(upperSlopes,1));
lowerSEMean = std(lowerSlopes) ./ sqrt(size(lowerSlopes,1));

yBuffer = 0.5;  % space above/below points

%% Up-regulation
subplot(2,1,1); hold on;
xline(0, '--k', 'LineWidth', 1);

for sIdx = 1:length(sessions)
    yVal = sessions(sIdx);

    % Individual points
    scatter(upperSlopes(:,sIdx), repmat(yVal, size(upperSlopes(:,sIdx))), 50, ...
        'MarkerFaceColor', upperFaded, 'MarkerEdgeColor', 'none');

    % Mean point
    scatter(meanUpperSlopes(sIdx), yVal, 100, 'MarkerFaceColor', upperCol, ...
        'MarkerEdgeColor', 'none', 'LineWidth', 1.5);

    % SEM line
    line([meanUpperSlopes(sIdx)-upperSEMean(sIdx), meanUpperSlopes(sIdx)+upperSEMean(sIdx)], ...
         [yVal, yVal], 'Color', upperCol, 'LineWidth', 1.5);

    % Significance test for slope ≠ 0
    [~, p, ~, statsSlope] = ttest(upperSlopes(:,sIdx), 0);
    p_upper(sIdx) = p;
    if p < alpha
        if p < 0.001
            starU = '***';
        elseif p < 0.01
            starU = '**';
        else
            starU = '*';
        end
        text(meanUpperSlopes(sIdx)+upperSEMean(sIdx)+0.05, yVal-0.02, starU, ...
            'Color', upperCol, 'FontSize', 12, 'HorizontalAlignment','left');

        n = numel(meanUpperSlopes(:,sIdx));
        d = statsSlope.tstat / sqrt(10);   % Cohen's d

        fprintf('Session %d: t(%d) = %.3f, p = %.4f, Cohen''s d = %.3f\n', ...
            sIdx, statsSlope.df, statsSlope.tstat, p, d);
    end
end

yticks(sessions);
yticklabels({'S1','S2','S3'});
ylim([min(sessions)-yBuffer, max(sessions)+yBuffer]);
xlabel('Slope');
ylabel('Session');
title('Up-regulation');
set(gca,'YDir','reverse')
grid on;

%% Down-regulation
subplot(2,1,2); hold on;
xline(0, '--k', 'LineWidth', 1);

for sIdx = 1:length(sessions)
    yVal = sessions(sIdx);

    % Individual points
    scatter(lowerSlopes(:,sIdx), repmat(yVal, size(lowerSlopes(:,sIdx))), 50, ...
        'MarkerFaceColor', lowerFaded, 'MarkerEdgeColor', 'none');

    % Mean point
    scatter(meanLowerSlopes(sIdx), yVal, 100, 'MarkerFaceColor', lowerCol, ...
        'MarkerEdgeColor', 'none', 'LineWidth', 1.5);

    % SEM line
    line([meanLowerSlopes(sIdx)-lowerSEMean(sIdx), meanLowerSlopes(sIdx)+lowerSEMean(sIdx)], ...
         [yVal, yVal], 'Color', lowerCol, 'LineWidth', 1.5);

    % Significance test for slope ≠ 0
    [~, p] = ttest(lowerSlopes(:,sIdx), 0);
    if p < alpha
        if p < 0.001
            starL = '***';
        elseif p < 0.01
            starL = '**';
        else
            starL = '*';
        end
        text(meanLowerSlopes(sIdx)+lowerSEMean(sIdx)+0.05, yVal - 0.04, starL, ...
            'Color', lowerCol, 'FontSize', 12, 'HorizontalAlignment','left');
    end
end

yticks(sessions);
yticklabels({'S1','S2','S3'});
ylim([min(sessions)-yBuffer, max(sessions)+yBuffer]);
xlabel('Slope');
ylabel('Session');
title('Down-regulation');
set(gca,'YDir','reverse')
grid on;