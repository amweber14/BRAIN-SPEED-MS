%% FIGURE 3C, D, & E

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Load variables
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
load('nfb_SES002_waveletResults.mat')
load('control_SES002_waveletResults.mat')

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Calculate difference between IGS1 and IGS2
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Difference
nfb_ses002_diffIGS1.P3.diff = (nfb_ses002_IG_wavelet_results.P3.power - nfb_ses002_IGS1_wavelet_results.P3.power);
nfb_ses002_diffIGS1.P4.diff = (nfb_ses002_IG_wavelet_results.P4.power - nfb_ses002_IGS1_wavelet_results.P4.power);
nfb_ses002_diffIGS1.Pz.diff = (nfb_ses002_IG_wavelet_results.Pz.power - nfb_ses002_IGS1_wavelet_results.Pz.power);

control_ses002_diffIGS1.P3.diff = (control_ses002_IG_wavelet_results.P3.power - control_ses002_IGS1_wavelet_results.P3.power);
control_ses002_diffIGS1.P4.diff = (control_ses002_IG_wavelet_results.P4.power - control_ses002_IGS1_wavelet_results.P4.power);
control_ses002_diffIGS1.Pz.diff = (control_ses002_IG_wavelet_results.Pz.power - control_ses002_IGS1_wavelet_results.Pz.power);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Plotting conditions individually
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% IGS1
nfb_ses002_IGS1.P3.diff = nfb_ses002_IGS1_wavelet_results.P3.power ;
nfb_ses002_IGS1.P4.diff = nfb_ses002_IGS1_wavelet_results.P4.power ;
nfb_ses002_IGS1.Pz.diff = nfb_ses002_IGS1_wavelet_results.Pz.power ;

control_ses002_IGS1.P3.diff = control_ses002_IGS1_wavelet_results.P3.power ;
control_ses002_IGS1.P4.diff = control_ses002_IGS1_wavelet_results.P4.power ;
control_ses002_IGS1.Pz.diff = control_ses002_IGS1_wavelet_results.Pz.power ;

% IGS2
nfb_ses002_IGS2.P3.diff = nfb_ses002_IG_wavelet_results.P3.power ;
nfb_ses002_IGS2.P4.diff = nfb_ses002_IG_wavelet_results.P4.power ;
nfb_ses002_IGS2.Pz.diff = nfb_ses002_IG_wavelet_results.Pz.power ;

control_ses002_IGS2.P3.diff = control_ses002_IG_wavelet_results.P3.power ;
control_ses002_IGS2.P4.diff = control_ses002_IG_wavelet_results.P4.power ;
control_ses002_IGS2.Pz.diff = control_ses002_IG_wavelet_results.Pz.power ;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Averaging
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
electrode_label = {'P3','P4','Pz'};

% Averaging across participants
for e = 1:numel(electrode_label)
    elec = electrode_label{e};
    nfb_ses002_diffIGS1.(elec).diff_avg = mean(nfb_ses002_diffIGS1.(elec).diff,3,'omitnan');
    control_ses002_diffIGS1.(elec).diff_avg = mean(control_ses002_diffIGS1.(elec).diff,3,'omitnan');
    nfb_ses002_IGS1.(elec).diff_avg = mean(nfb_ses002_IGS1.(elec).diff,3,'omitnan');
    control_ses002_IGS1.(elec).diff_avg = mean(control_ses002_IGS1.(elec).diff,3,'omitnan');
    nfb_ses002_IGS2.(elec).diff_avg = mean(nfb_ses002_IGS2.(elec).diff,3,'omitnan');
    control_ses002_IGS2.(elec).diff_avg = mean(control_ses002_IGS2.(elec).diff,3,'omitnan');
end

% Averaging across electrodes
nfb_ses002_diffIGS1_parietal_elec = cat(3, ...
    nfb_ses002_diffIGS1.P3.diff_avg, ...
    nfb_ses002_diffIGS1.P4.diff_avg, ...
    nfb_ses002_diffIGS1.Pz.diff_avg);
nfb_ses002_diffIGS1_parietal_elec_avg = mean(nfb_ses002_diffIGS1_parietal_elec,3);

control_ses002_diffIGS1_parietal_elec = cat(3, ...
    control_ses002_diffIGS1.P3.diff_avg, ...
    control_ses002_diffIGS1.P4.diff_avg, ...
    control_ses002_diffIGS1.Pz.diff_avg);
control_ses002_diffIGS1_parietal_elec_avg = mean(control_ses002_diffIGS1_parietal_elec,3);

nfb_ses002_IGS1_parietal_elec = cat(3, ...
    nfb_ses002_IGS1.P3.diff_avg, ...
    nfb_ses002_IGS1.P4.diff_avg, ...
    nfb_ses002_IGS1.Pz.diff_avg);
nfb_ses002_IGS1_parietal_elec_avg = mean(nfb_ses002_IGS1_parietal_elec,3);

control_ses002_IGS1_parietal_elec = cat(3, ...
    control_ses002_IGS1.P3.diff_avg, ...
    control_ses002_IGS1.P4.diff_avg, ...
    control_ses002_IGS1.Pz.diff_avg);
control_ses002_IGS1_parietal_elec_avg = mean(control_ses002_IGS1_parietal_elec,3);

nfb_ses002_IGS2_parietal_elec = cat(3, ...
    nfb_ses002_IGS2.P3.diff_avg, ...
    nfb_ses002_IGS2.P4.diff_avg, ...
    nfb_ses002_IGS2.Pz.diff_avg);
nfb_ses002_IGS2_parietal_elec_avg = mean(nfb_ses002_IGS2_parietal_elec,3);

control_ses002_IGS2_parietal_elec = cat(3, ...
    control_ses002_IGS2.P3.diff_avg, ...
    control_ses002_IGS2.P4.diff_avg, ...
    control_ses002_IGS2.Pz.diff_avg);
control_ses002_IGS2_parietal_elec_avg = mean(control_ses002_IGS2_parietal_elec,3);

% Averaging across groups
ses_002_diffIGS1_parietal = cat(3,nfb_ses002_diffIGS1_parietal_elec_avg,control_ses002_diffIGS1_parietal_elec_avg);
ses_002_diffIGS1_parietal = mean(ses_002_diffIGS1_parietal,3);

ses_002_IGS1_parietal = cat(3,nfb_ses002_IGS1_parietal_elec_avg,control_ses002_IGS1_parietal_elec_avg);
ses_002_IGS1_parietal = mean(ses_002_IGS1_parietal,3);

ses_002_IGS2_parietal = cat(3,nfb_ses002_IGS2_parietal_elec_avg,control_ses002_IGS2_parietal_elec_avg);
ses_002_IGS2_parietal = mean(ses_002_IGS2_parietal,3);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Plotting
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
time_data_centered = -1:1/500:(1);
time_data_centered(end) = [];
freqs = 4:20;

% Difference
figure;
imagesc(time_data_centered, freqs, ses_002_diffIGS1_parietal(1:17,1000:2000));
set(gca, 'ydir', 'normal');
colormap('jet');
xlabel('Time (s)');
ylabel('Frequency (Hz)');

xlim([-0.5 .5])
ylim([4 20])

yticks([4 8 12 16 20]);
yticklabels({'4','8','12','16','20'});

title('IGS2 - IGS1')
colorbar;
set(gcf, 'Color', 'w');
cb = colorbar;
cb.Label.String = 'IGS2 - IGS1 (\muV^2)';

hold on
xline(0, ':', 'Color', 'k', 'LineWidth', 1.5);

% IGS1
figure;
imagesc(time_data_centered, freqs, ses_002_IGS1_parietal(1:17,1000:2000));
set(gca, 'ydir', 'normal');
colormap('jet');
xlabel('Time (s)');
ylabel('Frequency (Hz)');

xlim([-0.5 .5])
ylim([4 20])

yticks([4 8 12 16 20]);
yticklabels({'4','8','12','16','20'});

title('IGS1')
colorbar;
set(gcf, 'Color', 'w');
cb = colorbar;
cb.Label.String = '\muV^2';

hold on
xline(0, ':', 'Color', 'k', 'LineWidth', 1.5);

% IGS2
figure;
imagesc(time_data_centered, freqs, ses_002_IGS2_parietal(1:17,1000:2000));
set(gca, 'ydir', 'normal');
colormap('jet');
xlabel('Time (s)');
ylabel('Frequency (Hz)');

xlim([-0.5 .5])
ylim([4 20])

yticks([4 8 12 16 20]);
yticklabels({'4','8','12','16','20'});

title('IGS2')
colorbar;
set(gcf, 'Color', 'w');
cb = colorbar;
cb.Label.String = '\muV^2';

hold on
xline(0, ':', 'Color', 'k', 'LineWidth', 1.5);
