% This function identifies clusters significantly different from baseline
% in an ERP waveform. 

% INPUTS: 
% data_to_analyze: ERP data to analyze. 1000 samples.
% electrodeNumber: The row within data_to_analyze that should be analyzed.

% OUTPUTS:
% clusterTable: Table containing information about each identified significant cluster, including its start/end time, peak amplitude, peak latency, and duration.
% permutation_distribution: Distribution of average significant run lengths obtained from 5,000 randomized permutations.

function [clusterTable,permutation_distribution] = bootstrap_ERP(data_to_analyze,electrodeNumber)

    currentChannel = data_to_analyze(electrodeNumber,:);

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    % get baseline
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    baseline_period = currentChannel(251:500);                             % identify period as baseline
    baseline_mean = mean(baseline_period);                                 % mean of baseline
    baseline_sd = std(baseline_period);                                    % standard deviation of baseline
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    % 
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    unfiltered_sigs = nan(1,1000);                                         % create variable to store whether each time poitn is significant
    for point = 1:1000
        currentPoint = currentChannel(point);
        if currentPoint > baseline_mean+(1.96*baseline_sd) || currentPoint < baseline_mean-(1.96*baseline_sd)
            unfiltered_sigs(point) = 1;
        end
    end
    
    permutation_distribution = zeros(1,5000);
    for permutation = 1:5000
        permutation_sigs = zeros(1,1000);
        random_order = randperm(1000);
        data_randomized = currentChannel(random_order);
        for point = 1:1000
            currentPoint = data_randomized(point);
            if currentPoint > baseline_mean+(2.58*baseline_sd) || currentPoint < baseline_mean-(2.58*baseline_sd)
                permutation_sigs(point) = 1;
            end
        end
        % Find run boundaries
        d = diff([0 permutation_sigs 0]);                                  % pad with zeros so edge runs count
        start_idx = find(d == 1);                                          % where a run of ones starts
        end_idx   = find(d == -1) - 1;                                     % where a run ends
        run_lengths = end_idx - start_idx + 1;                             % Compute run lengths
        avg_run_length = mean(run_lengths);                                % Average run length
        permutation_distribution(permutation) = avg_run_length;
    end
    
    permutation_cutoff = prctile(permutation_distribution,95);
    minLen = permutation_cutoff;                                           % minimum allowed run length
    x = isnan(unfiltered_sigs);                                            % nan mask
    b = ~x;                                                                % 1 where numbers, 0 where NaNs
    % Find run boundaries of the 1s:
    d = diff([0 b 0]);
    start_idx = find(d == 1);
    end_idx   = find(d == -1) - 1;
    % Compute lengths
    run_lengths = end_idx - start_idx + 1;
    filtered_sigs = unfiltered_sigs;

    % Any run length < minLen → convert those 1s to NaN
    for k = 1:length(run_lengths)
        if run_lengths(k) < minLen
            filtered_sigs(start_idx(k):end_idx(k)) = NaN;
        end
    end

    filtered_sigs = filtered_sigs+max(currentChannel);
    figure; 
    hold on
    plot(-1000:2:999,currentChannel);
    plot(-1000:2:999,filtered_sigs)
    
    clusterTable = array2table(zeros(length(start_idx),8));
    clusterTable.Properties.VariableNames = {'Cluster','ClusterStartIdx','ClusterEndIdx','ClusterStartTime','ClusterEndTime','ClusterPeak','ClusterPeakLatency','ClusterDuration'};
    
    for cluster = 1:length(start_idx)
        currentMax = max(currentChannel(start_idx(cluster):end_idx(cluster)));
        
        currentMin = min(currentChannel(start_idx(cluster):end_idx(cluster)));
        displayText = '0';
        latencyToPeak = 0;
        if abs(currentMax) > abs(currentMin)
            displayText = num2str(round(currentMax,2));
            latencyToPeak = -1000+find(currentChannel == currentMax)*2;
        elseif abs(currentMin) > abs(currentMax)
            displayText = num2str(round(currentMin,2));
            latencyToPeak = -1000+find(currentChannel == currentMin)*2;
        end
        text(-1000+2*start_idx(cluster),max(filtered_sigs)+0.1,displayText,'FontSize',6);
        clusterTable.Cluster(cluster) = cluster;
        clusterTable.ClusterStartIdx(cluster) = start_idx(cluster);
        clusterTable.ClusterEndIdx(cluster) = end_idx(cluster);
        clusterTable.ClusterStartTime(cluster) = -1000+2*start_idx(cluster);
        clusterTable.ClusterEndTime(cluster) = -1000+2*end_idx(cluster);
        clusterTable.ClusterPeak(cluster) = str2num(displayText);
        clusterTable.ClusterPeakLatency(cluster) = latencyToPeak(1);
        clusterTable.ClusterDuration(cluster) = (end_idx(cluster)-start_idx(cluster))*2;
    end
end