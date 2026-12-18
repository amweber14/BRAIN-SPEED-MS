%% from bootstrap_ERP_saving_N1_summary
participants = {'S101','S102','S103','S104','S105','S106','S107','S109', 'S110','S111', 'S201', 'S202', 'S203','S204','S205','S206','S207','S208', 'S209', 'S210',}; 
sessions     = {'SES002','SES006'};
channels     = {'P3z4'};

% Preallocate results
Results = table();

row = 1;

for p = 1:numel(participants)
    for s = 1:numel(sessions)
        for c = 1:numel(channels)

            % Construct filename
            filename = sprintf('%s_%s_%s.mat', ...
                participants{p}, sessions{s}, channels{c});

            if ~isfile(filename)
                warning('File not found: %s', filename);
                continue
            end

            % Load file
            load(filename)

            % Get table dynamically
            tblName = sprintf('%s_%s_clusterTable', ...
                participants{p}, sessions{s});
            T = eval(tblName);

            % Find overlapping cluster (150–250)
            idx = T.ClusterStartTime <= 300 & T.ClusterEndTime >= 150;

            % Extract cluster peak (NaN if none found)
            if any(idx)
                peak = T.ClusterPeak(find(idx));
                [peak, latencyIdx] = min(peak);
                latency = T.ClusterPeakLatency(find(idx));
                latency = latency(latencyIdx);

            else
                peak = NaN;
                latency = NaN;
            end

            % Store result
            Results.Participant{row,1} = participants{p};
            Results.Session{row,1}     = sessions{s};
            Results.Channel{row,1}     = channels{c};
            Results.ClusterPeak(row,1) = peak;
            Results.PeakLatency(row,1) = latency;

            row = row + 1;
        end
    end
end

N1_results = Results;
Results = table();

%% from bootstrap_ERP_saving_P1_summary
%% grabbing OP averaged
participants = {'S101','S102','S103','S104','S105','S106','S107','S109', 'S110','S111', 'S201', 'S202', 'S203','S204','S205','S206','S207','S208', 'S209', 'S210',};   % add more if needed
sessions     = {'SES002','SES006'};
channels     = {'P3z4'};

% Preallocate results
Results = table();

row = 1;

for p = 1:numel(participants)
    for s = 1:numel(sessions)
        for c = 1:numel(channels)

            % Construct filename
            filename = sprintf('%s_%s_%s.mat', ...
                participants{p}, sessions{s}, channels{c});

            if ~isfile(filename)
                warning('File not found: %s', filename);
                continue
            end

            % Load file
            load(filename)

            % Get table dynamically
            tblName = sprintf('%s_%s_clusterTable', ...
                participants{p}, sessions{s});
            T = eval(tblName);

            % Find overlapping cluster (150–250)
            idx = T.ClusterStartTime <= 300 & T.ClusterEndTime >= 150;

            % Extract cluster peak (NaN if none found)
            if any(idx)
                peak = T.ClusterPeak(find(idx));
                [peak, latencyIdx] = max(peak);
                latency = T.ClusterPeakLatency(find(idx));
                latency = latency(latencyIdx);

            else
                peak = NaN;
                latency = NaN;
            end

            % Store result
            Results.Participant{row,1} = participants{p};
            Results.Session{row,1}     = sessions{s};
            Results.Channel{row,1}     = channels{c};
            Results.ClusterPeak(row,1) = peak;
            Results.PeakLatency(row,1) = latency;

            row = row + 1;
        end
    end
end

P1_results = Results;
Results = table();

%% create P1-N1 amplitude tables
IGS1_results_correct = N1_results;
IGS1_results_correct_P1 = P1_results;

P1_N1_amplitudes = table();
participants = {'S101','S102','S103','S104','S105','S106','S107','S109', 'S110','S111', 'S201', 'S202', 'S203','S204','S205','S206','S207','S208', 'S209', 'S210',};   % add more if needed
sessions     = {'SES002','SES006'};
channels     = {'P3z4'};

row = 1;

for p = 1:numel(participants)
    for s = 1:numel(sessions)
        for c = 1:numel(channels)

            % Find matching rows in both tables
            idxP1 = strcmp(IGS1_results_correct_P1.Participant, participants{p}) & ...
                    strcmp(IGS1_results_correct_P1.Session, sessions{s}) & ...
                    strcmp(IGS1_results_correct_P1.Channel, channels{c});

            idxN1 = strcmp(IGS1_results_correct.Participant, participants{p}) & ...
                    strcmp(IGS1_results_correct.Session, sessions{s}) & ...
                    strcmp(IGS1_results_correct.Channel, channels{c});

            % Only compute if both exist
            if any(idxP1) && any(idxN1)
                p2p = IGS1_results_correct_P1.ClusterPeak(idxP1) - ...
                      IGS1_results_correct.ClusterPeak(idxN1);
                P1_peak = IGS1_results_correct_P1.ClusterPeak(idxP1);
                N1_peak = IGS1_results_correct.ClusterPeak(idxN1);

                P1_N1_amplitudes.Participant{row,1} = participants{p};
                P1_N1_amplitudes.Session{row,1}     = sessions{s};
                P1_N1_amplitudes.Channel{row,1}     = channels{c};
                P1_N1_amplitudes.N1_P1(row,1)       = p2p;
                P1_N1_amplitudes.P1(row,1)          = P1_peak;
                P1_N1_amplitudes.N1(row,1)          = N1_peak;
                P1_N1_amplitudes.PeakLatency_N1(row,1)       = IGS1_results_correct.PeakLatency(idxN1);
                P1_N1_amplitudes.PeakLatency_P1(row,1)       = IGS1_results_correct_P1.PeakLatency(idxP1);

                row = row + 1;
            end
        end
    end
end
