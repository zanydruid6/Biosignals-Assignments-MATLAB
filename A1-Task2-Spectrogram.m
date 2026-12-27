% Task 2: Time-Frequency Analysis (Spectrogram)

% This script performs time-frequency analysis of an EEG signal using the spectrogram
% with two different sets of parameters.

% ----------------------------------------------------------------------
% 1. Load EEG Data (Adapt this to your data loading method)
% ----------------------------------------------------------------------

clear all;   % Clear all variables from workspace
clc;         % Clear the command window

% *** IMPORTANT: EDIT THIS SECTION CAREFULLY ***
data_file = 'EEG lab 12.3 klo 9-L03.mat';  % Replace with your actual .mat file name
% Check the filename and path VERY CAREFULLY

% Load the .mat file
try
    loaded_data = load(data_file);
catch
    error('Could not load the data file: %s. Please check the filename and path.', data_file);
end

% Inspect the contents of the loaded data
whos  % Show variables in workspace
disp(loaded_data); % Display the structure to see its fields

% *** VERY IMPORTANT: DETERMINE THE CORRECT VARIABLE NAME ***
% Use the output of 'whos' and 'disp(loaded_data)' to find the
% actual name of the variable containing your EEG signal.
% Replace 'your_eeg_variable' with the CORRECT name.
if isfield(loaded_data, 'data')
    EEG_data = loaded_data.data;
else
    error('EEG signal not found in loaded data.  Inspect loaded_data with disp().')
end

% Verify that EEG_data now exists
whos % Show variables in workspace

% *** IMPORTANT: SET THE SAMPLING FREQUENCY ***
fs = 1000;      % Replace with the ACTUAL sampling frequency of your EEG data (in Hz)
% This is crucial for accurate frequency analysis!

% ----------------------------------------------------------------------
% 2. Task 2: Time-Frequency Analysis (Spectrogram)
% ----------------------------------------------------------------------

% Parameter Set 1
window_length_spec1 = 128;
overlap_spec1 = 64;
nfft_spec1 = 256;

% Calculate spectrogram
% Check if EEG_data is a vector; if not, take the first column
if size(EEG_data, 2) > 1
    EEG_data_vector = EEG_data(:, 1);
else
    EEG_data_vector = EEG_data;
end
[s1, f_spec1, t1] = spectrogram(EEG_data_vector, window_length_spec1, overlap_spec1, nfft_spec1, fs); % Order changed

% Parameter Set 2
window_length_spec2 = 256;
overlap_spec2 = 192;
nfft_spec2 = 512;

% Calculate spectrogram
% Use the same EEG_data_vector as before
[s2, f_spec2, t2] = spectrogram(EEG_data_vector, window_length_spec2, overlap_spec2, nfft_spec2, fs); % Order changed

% ----------------------------------------------------------------------
% 3. Plotting Task 2
% ----------------------------------------------------------------------

figure;

% Spectrogram 1
subplot(2, 1, 1);
surf(t1, f_spec1, 10*log10(abs(s1)), 'EdgeColor', 'none'); % Order changed
axis tight;
colorbar;
view(0, 90);  % View from directly above
title('Spectrogram (Parameter Set 1)');
xlabel('Time (s)');
ylabel('Frequency (Hz)');
set(gca, 'Clim', [-100 45]);  % Set color limits

% Spectrogram 2
subplot(2, 1, 2);
surf(t2, f_spec2, 10*log10(abs(s2)), 'EdgeColor', 'none'); % Order changed
axis tight;
colorbar;
view(0, 90);  % View from directly above
title('Spectrogram (Parameter Set 2)');
xlabel('Time (s)');
ylabel('Frequency (Hz)');
set(gca, 'Clim', [-100 45]);  % Set color limits

suptitle('Task 2: Spectrograms');

% ----------------------------------------------------------------------
% 4. Report Preparation (Text - Add to Your Report)
% ----------------------------------------------------------------------

% 2.1 Figures:
%    - Include the generated figures in your report.
%    - In the figure captions, list the parameters used for each spectrogram.
%    - Explain and discuss the figures:
%      - Describe what you observe in each spectrogram (e.g., changes in frequency content over time).
%      - Relate the differences between the spectrograms to the parameter choices.
%      - Refer to Figure 5 from the "Introduction A1 (2).pdf" document for examples.

% 2.2 Spectrogram Analysis:
%    - Discuss what you see in the spectrograms in detail.
%    - Explain how the window length, overlap, and NFFT affect the time and frequency resolution,
%      as well as the smoothness of the spectrogram.
%    - Connect your observations to the theory from the "Introduction A1 (2).pdf" document.
%    - For example:
%      - Did a shorter window length provide better time resolution, allowing you to see rapid changes
%        in frequency?
%      - Did more overlap create a smoother spectrogram, making it easier to identify trends?
%      - How did NFFT affect the clarity of the frequency bands?