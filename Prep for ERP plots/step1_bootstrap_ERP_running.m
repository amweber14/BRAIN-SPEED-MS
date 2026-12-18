% This script calls the bootstrap_ERP function and creates cluster tables
% for extraction. 
% Before running. EEGLAB dataset of interest must be open. 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Setting variables
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
participant_session = 'S101_SES002';
electrode_names = {'P3','P4','Pz'};
electrode_numbers = zeros(size(electrode_names));                          % Initialize array for indices

for i = 1:length(electrode_names)                                          % Loop through channel names and find their row in EEG.chanlocs
    idx = find(strcmp({EEG.chanlocs.labels}, electrode_names{i}));
    if ~isempty(idx)
        electrode_numbers(i) = idx;
    else
        warning('Electrode %s not found!', electrode_names{i});
        electrode_numbers(i) = NaN;
    end
end
disp('Electrode numbers:');                                                % Optional: display electrode numbers 

outputDir_IGS2 = ; % Enter your output directory
outputDir_IGS1 = ; % Enter your output directory

outputIdentifier = 'parietalElec'; 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% IGS2
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
outputDir = outputDir_IGS2;

if ~exist(outputDir, 'dir')                                                % Create output directory if it doesn't exist
    mkdir(outputDir);
end

all_data = [];
all_data = EEG.data;

correct_trials = logical([]);                                              % Extracting IGS2 correct trials
for t = 1:size(all_data,3)
    correct_trials(t) = contains(EEG.epoch(t).eventtype{1}, 'IGS2 correct');
end

correct_data = [];
correct_data = all_data(electrode_numbers,:,correct_trials);               % Saving IGS2 correct trails data
correct_data = mean(correct_data,1);                                       % Average across electrodes 
correct_data = mean(correct_data,3);                                       % Average across trials

[clusterTable, permutation_distribution] = bootstrap_ERP(correct_data, 1);
clusterTable_name = sprintf('%s_clusterTable', participant_session);
permutation_distribution_name = sprintf('%s_permutation_distribution', participant_session);
eval([clusterTable_name ' = clusterTable;']);
eval([permutation_distribution_name ' = permutation_distribution;']);
filename = fullfile(outputDir, sprintf('%s_%s.mat', participant_session, currentName));
save(filename, clusterTable_name, permutation_distribution_name);

figFile = fullfile(outputDir, sprintf('%s_%s.fig', participant_session, currentName));
saveas(gcf, figFile);   
close(gcf);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% IGS1
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
outputDir = outputDir_IGS1;

if ~exist(outputDir, 'dir')                                                % Create output directory if it doesn't exist
    mkdir(outputDir);
end

all_data = [];
all_data = EEG.data;

correct_trials = logical([]);                                              % Extracting IGS1 correct trials
for t = 1:size(all_data,3)
    correct_trials(t) = contains(EEG.epoch(t).eventtype{1}, 'IGS1 correct');
end

correct_data = [];
correct_data = all_data(electrode_numbers,:,correct_trials);               % Saving IGS1 correct trails data
correct_data = mean(correct_data,1);                                       % Average across electrodes 
correct_data = mean(correct_data,3);                                       % Average across trials

[clusterTable, permutation_distribution] = bootstrap_ERP(correct_data, 1);
clusterTable_name = sprintf('%s_clusterTable', participant_session);
permutation_distribution_name = sprintf('%s_permutation_distribution', participant_session);
eval([clusterTable_name ' = clusterTable;']);
eval([permutation_distribution_name ' = permutation_distribution;']);
filename = fullfile(outputDir, sprintf('%s_%s.mat', participant_session, currentName));
save(filename, clusterTable_name, permutation_distribution_name);

figFile = fullfile(outputDir, sprintf('%s_%s.fig', participant_session, currentName));
saveas(gcf, figFile);   
close(gcf);
