% Assignment 1: Spectral Analysis of EEG (adapt for ECG)

% 1.  Load your ECG data
% Replace 'your_ecg_data.mat' with the actual filename/path
% and adjust the loading method if necessary.  If it's a .txt or .csv,
% use 'load' or 'readtable'.  If it's in another format, find the
% appropriate MATLAB function (e.g., audioread for audio files).
load('your_ecg_data.mat');  % This assumes your data is in a .mat file
% The variable containing your ECG signal should be named 'ecg_signal'
% or change the name in subsequent code.

% Get sampling frequency
% Replace this with the actual sampling frequency of your data
fs = 1000; % Example: 1000 Hz

% 2. Task 1: Power Spectrum Estimation (Welch's Method)

% Parameter set 1: High variance (noisy)
window_length1 = 128;
overlap1 = 0;   % No overlap for higher variance
nfft1 = 256;    % Number of DFT points
% Calculate power spectrum using pwelch
[pxx1, f1] = pwelch(ecg_signal, window_length1, overlap1, nfft1, fs);

% Parameter set 2: Smoother estimate
window_length2 = 256;
overlap2 = 128; % 50% overlap for smoother result
nfft2 = 512;
% Calculate power spectrum using pwelch
[pxx2, f2] = pwelch(ecg_signal, window_length2, overlap2, nfft2, fs);

% Plotting Task 1
figure;

% Plot 1: High variance
subplot(2, 1, 1);
plot(f1, 10*log10(pxx1)); % Convert to dB
title('Power Spectrum (High Variance)');
xlabel('Frequency (Hz)');
ylabel('Power/PSD (dB)');

% Plot 2: Smoother
subplot(2, 1, 2);
plot(f2, 10*log10(pxx2)); % Convert to dB
title('Power Spectrum (Smoother)');
xlabel('Frequency (Hz)');
ylabel('Power/PSD (dB)');

% Add a general title
suptitle('Task 1: Power Spectral Density Estimates');

% 3. Task 2: Time-Frequency Analysis (Spectrogram)

% Parameter set 1
window_length_spec1 = 128;
overlap_spec1 = 64;
nfft_spec1 = 256;

% Calculate spectrogram
[s1, t1, f_spec1] = spectrogram(ecg_signal, window_length_spec1, overlap_spec1, nfft_spec1, fs);

% Parameter set 2
window_length_spec2 = 256;
overlap_spec2 = 192;
nfft_spec2 = 512;

% Calculate spectrogram
[s2, t2, f_spec2] = spectrogram(ecg_signal, window_length_spec2, overlap_spec2, nfft_spec2, fs);

% Plotting Task 2
figure;

% Spectrogram 1
subplot(2, 1, 1);
surf(t1, f_spec1, 10*log10(abs(s1)), 'EdgeColor', 'none');
axis tight;
colorbar;
view(0, 90);
title('Spectrogram (Parameter Set 1)');
xlabel('Time (s)');
ylabel('Frequency (Hz)');
set(gca, 'Clim', [-100 45]); % Color scale manipulation

% Spectrogram 2
subplot(2, 1, 2);
surf(t2, f_spec2, 10*log10(abs(s2)), 'EdgeColor', 'none');
axis tight;
colorbar;
view(0, 90);
title('Spectrogram (Parameter Set 2)');
xlabel('Time (s)');
ylabel('Frequency (Hz)');
set(gca, 'Clim', [-100 45]); % Color scale manipulation

% Add a general title
suptitle('Task 2: Spectrograms');

% Task 3: Stationarity Analysis (Discussion in Report)
% You'll analyze the spectrograms visually and discuss stationarity
% in your report. The code generates the spectrograms, but the
% interpretation is up to you.