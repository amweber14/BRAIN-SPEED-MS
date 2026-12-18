%% P3z4 
for i = 1:size(P1_N1_amplitudes_P3z4_IGS1,1)
    SES002(i) = contains(P1_N1_amplitudes_P3z4_IGS1.Session(i),'SES002');
    SES006(i) = contains(P1_N1_amplitudes_P3z4_IGS1.Session(i),'SES006');
end 

% IGS1 correct
IGS1_SES002_correct_peak_avg = P1_N1_amplitudes_P3z4_IGS1.N1(SES002);
IGS1_SES006_correct_peak_avg = P1_N1_amplitudes_P3z4_IGS1.N1(SES006);

% IGS2 correct
IGS2_SES002_correct_peak_avg = P1_N1_amplitudes_P3z4_IGS2.N1(SES002);
IGS2_SES006_correct_peak_avg =  P1_N1_amplitudes_P3z4_IGS2.N1(SES006);

% R2 correct
R2S2_SES002_correct_peak_avg = P1_N1_amplitudes_P3z4_R2S2.N1(SES002);
R2S2_SES006_correct_peak_avg =  P1_N1_amplitudes_P3z4_R2S2.N1(SES006);

