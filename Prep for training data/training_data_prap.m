participants = [101:107, 109:111];
sessions = 3:5;
blocks = 1:3;

results = struct(); % master struct to store everything

for p = participants
    for s = sessions
        for b = blocks
            
            % Dynamically access correct fields
            subjField = sprintf('S%d', p);
            sessField = sprintf('Session_%d', s);
            blockField = sprintf('Block_%d', b);
            
            data = BRAIN_SPEED_Training_Compiled.(subjField).(sessField).(blockField);
            
            order = data.trial_order(1:end-1);
            powerStruct = data.power_per_trial;

            % --- Upper trials ---
            upper_trial_lengths = data.trial_length(order == 1);
            upper_trial_idx = find(order == 1);

            upperAvgLast15 = []; 

            for i = 1:length(upper_trial_idx)
                trialNum = upper_trial_idx(i);

                if upper_trial_lengths(i) > 20
                    continue
                end

                fieldName = sprintf('trial%d', trialNum);
                trialData = powerStruct.(fieldName);

                lastValues = trialData(max(end-14,1):end);
                upperAvgLast15 = [upperAvgLast15, mean(lastValues)];
            end

            if length(upperAvgLast15) >= 3
                firstUpperMean = mean(upperAvgLast15(1:3));
                lastUpperMean = mean(upperAvgLast15(end-2:end));
            else
                firstUpperMean = NaN;
                lastUpperMean = NaN;
            end

            % --- Lower trials ---
            lower_trial_lengths = data.trial_length(order == -1);
            lower_trial_idx = find(order == -1);

            lowerAvgLast15 = [];

            for i = 1:length(lower_trial_idx)
                trialNum = lower_trial_idx(i);

                if lower_trial_lengths(i) > 20
                    continue
                end

                fieldName = sprintf('trial%d', trialNum);
                trialData = powerStruct.(fieldName);

                lastValues = trialData(max(end-14,1):end);
                lowerAvgLast15 = [lowerAvgLast15, mean(lastValues)];
            end

            if length(lowerAvgLast15) >= 3
                firstLowerMean = mean(lowerAvgLast15(1:3));
                lastLowerMean = mean(lowerAvgLast15(end-2:end));
            else
                firstLowerMean = NaN;
                lastLowerMean = NaN;
            end

            % --- Store results ---
            results.(subjField).(sessField).(blockField).firstUpperMean = firstUpperMean;
            results.(subjField).(sessField).(blockField).lastUpperMean = lastUpperMean;
            results.(subjField).(sessField).(blockField).firstLowerMean = firstLowerMean;
            results.(subjField).(sessField).(blockField).lastLowerMean = lastLowerMean;
        end
    end
end