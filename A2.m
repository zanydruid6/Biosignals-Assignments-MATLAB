% BBT.HTI.501 Processing of Biosignals
% Assignment 2: Using a feature from the power spectrum of the
% EEG to assess depth of anesthesia

% Preliminary steps:
% 1) Create a MATLAB file for your assignment (.m or .mlx).
% 2) Load the file A2_data.mat
% 3) Get familiar with the data structure in the .mat-file.

% Clear workspace and command window (optional but good practice)
clear;
clc;

% Load the data
load('A2_data.mat'); % [cite: 11]

% --- 1) Make a plot combining the EEG signal & before and after annotations ---
figure; % [cite: 14] Create a new figure
hold on; % [cite: 14] Hold the current axes to add multiple plots

% Plot the EEG signal
plot(eeg_time, eeg_ch); % [cite: 14]

% Scale the before and after signals for better visibility
before_scaled = before * 100; % [cite: 15]
after_scaled = after * 100;  % [cite: 15]

% Plot the scaled annotation signals
plot(annot_time, before_scaled); % [cite: 14]
plot(annot_time, after_scaled);  % [cite: 14]

hold off; % [cite: 14] Release the hold

% Add labels and title
xlabel('Time (seconds)');
ylabel('Amplitude (µV) / Scaled Annotation');
legend('EEG', 'Before Anesthesia', 'After Anesthesia');
title('EEG Signal with Before and After Annotations');

% --- 2) What is the sampling frequency of the EEG signal? ---
% Hint: Calculate the average time between two consecutive samples and calculate the fs
% from that (f=1/T). If needed, sketch the idea first as a pseudo code for two samples and
% then expand the idea for the rest of the samples.
time_diffs = diff(eeg_time); % [cite: 17, 18, 19] Calculate the time differences between consecutive samples
avg_time_diff = mean(time_diffs); % [cite: 17, 18, 19] Calculate the average time difference
fs_eeg = 1 / avg_time_diff; % [cite: 17, 18, 19] Calculate the sampling frequency

fprintf('The sampling frequency of the EEG signal is: %f Hz\n', fs_eeg);

% --- 3) Before processing EEG, we usually pre-filter the signal to remove very low frequencies ---
% Design a highpass filter with a cut-off frequency of 0.5 Hz.
% Would you use a FIR or IIR for this type of problem? Justify your selection.
% Plot the frequency response of the filter to check whether it really does what you want.
% Check the filter's phase shift, is it linear? In offline calculations phase shifts can be
% corrected using the filtfilt.m function. You can use it in this situation as well.
% Name the resulting signal, for example, eeg_f.

% Filter design (Example FIR filter)
% [order, Wn] = buttord(Wp, Ws, Rp, Rs); % Filter order selection
% b = fir1(order, Wn, 'high');
%Example IIR filter design
[b, a] = butter(4, 0.5/(fs_eeg/2), 'high'); % 4th order Butterworth highpass filter

% Frequency response
[h, f] = freqz(b, a, 1024, fs_eeg); % [cite: 20, 21, 22, 23, 24, 25]

figure;
plot(f, abs(h));
xlabel('Frequency (Hz)');
ylabel('Magnitude Response');
title('Highpass Filter Frequency Response');

% Phase response
figure;
plot(f, angle(h));
xlabel('Frequency (Hz)');
ylabel('Phase Response (radians)');
title('Highpass Filter Phase Response');

% Apply the filter using filtfilt for zero-phase filtering
eeg_f = filtfilt(b, a, eeg_ch); % [cite: 20, 21, 22, 23, 24, 25]

% --- 4) Plot both the original and filtered EEG. Comment on the differences / what you see. ---
% In which parts of the recording does this filter especially have an effect? Why?

figure; % [cite: 26, 27]
subplot(2, 1, 1);
plot(eeg_time, eeg_ch);
title('Original EEG Signal');
xlabel('Time (seconds)');
ylabel('Amplitude (µV)');

subplot(2, 1, 2);
plot(eeg_time, eeg_f);
title('Filtered EEG Signal (Highpass)');
xlabel('Time (seconds)');
ylabel('Amplitude (µV)');

% --- 5) We are now going to calculate the spectral entropy of the EEG ---
% First, we calculate the PSD in a window and then we calculate the Entropy of the PSD.
% We do that over windows moving through the data with some overlap.
% In this example, we will use 5-second windows with 50% overlap.
% The function entropy_eeg.m implements the movement of the window and calculation of PSD's.
% It then calls a function spectral_entropy.m that calculates the entropy. You are supposed to write
% the body of the function spectral_entropy.m yourself.
% Study the entropy_eeg.m function and try to understand how it works.
% Study the equations 3-5 in SpectralEntropyDOA.pdf and implement them in the function spectral_entropy.m

% Run the entropy_eeg function
[H, H_t] = entropy_eeg(eeg_f, fs_eeg); % [cite: 28, 29, 30, 31, 32, 33, 34, 35, 36]

% --- 7) Plot 100*H together with the bis_ch in one picture. Add also the before and after signals to the same figure. ---
% Compare the entropy and BIS signals: What parts are similar, what parts are different? Can you guess
% why these differences occur? How could the spectral entropy signal be improved
% (think of pre- as well as post-processing possibilities)?

figure; % [cite: 36, 37, 38]
hold on;

plot(H_t, 100 * H); % Scaled entropy
plot(bis_time, bis_ch); % BIS values
plot(annot_time, before_scaled); % Before anesthesia
plot(annot_time, after_scaled); % After anesthesia

hold off;

xlabel('Time (seconds)');
ylabel('Scaled Entropy / BIS / Scaled Annotation');
legend('Scaled Entropy', 'BIS', 'Before Anesthesia', 'After Anesthesia');
title('Scaled Spectral Entropy and BIS');