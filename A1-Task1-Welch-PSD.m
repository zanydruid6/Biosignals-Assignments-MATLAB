%  Task 1: Power Spectrum Estimation (Welch's Method)

%  This script calculates power spectrum estimates of an EEG signal using Welch's method
%  with two different sets of parameters.

%  ----------------------------------------------------------------------
%  1. Load EEG Data
%  ----------------------------------------------------------------------

clear all;   %  Clear all variables from workspace
clc;         %  Clear the command window

%  *** IMPORTANT: EDIT THIS SECTION CAREFULLY ***
data_file = 'EEG lab 12.3 klo 9-L03';  %  Replace with your ACTUAL .mat file name (RENAME if needed!)
%  Ensure the filename and path are correct!

%  Load the .mat file
try
    loaded_data = load(data_file);
catch
    error('Could not load the data file: %s. Please check the filename and path.', data_file);
end

%  Inspect the contents of the loaded data
whos  %  Show variables in workspace
disp(loaded_data); %  Display the structure to see its fields

%  *** VERY IMPORTANT: DETERMINE THE CORRECT VARIABLE NAME ***
%  Use the output of 'whos' and 'disp(loaded_data)' to find the
%  actual name of the variable containing your EEG signal.
%  Replace 'your_eeg_variable' with the CORRECT name.
if isfield(loaded_data, 'data')
    EEG_data = loaded_data.data;
else
    error('EEG signal not found in loaded data.  Inspect loaded_data with disp().')
end

%  Verify that EEG_data now exists
whos %  Show variables in workspace

%  *** IMPORTANT: SET THE SAMPLING FREQUENCY ***
fs = 1000;      %  Replace with the ACTUAL sampling frequency of your EEG data (in Hz)
%  This is crucial for accurate frequency analysis!

%  ----------------------------------------------------------------------
%  2. Task 1: Power Spectrum Estimation (Welch's Method)
%  ----------------------------------------------------------------------

%  Parameter Set 1: High Variance (Noisy)
window_length1 = 128;  %  Short window (poorer freq. resolution, higher variance)
overlap1 = 0;          %  No overlap (higher variance)
nfft1 = 128;           %  Fewer DFT points (poorer freq. resolution)

%  Calculate power spectrum using pwelch
[pxx1, f1] = pwelch(EEG_data, window_length1, overlap1, nfft1, fs);

%  Parameter Set 2: Smoother Estimate
window_length2 = 256;  %  Longer window (better freq. resolution, smoother)
overlap2 = 192;        %  High overlap (75%) (smoother)
nfft2 = 512;           %  More DFT points (better freq. resolution)

%  Calculate power spectrum using pwelch
[pxx2, f2] = pwelch(EEG_data, window_length2, overlap2, nfft2, fs);

%  ----------------------------------------------------------------------
%  3. Plotting Task 1
%  ----------------------------------------------------------------------

figure;

%  Plot 1: High Variance
subplot(2, 1, 1);
plot(f1, 10 * log10(pxx1));  %  Convert power to dB
title('Power Spectrum (High Variance)');
xlabel('Frequency (Hz)');
ylabel('PSD (dB)');
%  Add a text box to display parameters for the report
caption1 = sprintf('Window: %d, Overlap: %d, NFFT: %d', window_length1, overlap1, nfft1);
annotation('textbox', [0.15, 0.45, 0.7, 0.05], 'String', caption1, 'FitBoxToText', 'on', 'EdgeColor', 'none');

%  Plot 2: Smoother
subplot(2, 1, 2);
plot(f2, 10 * log10(pxx2));  %  Convert power to dB
title('Power Spectrum (Smoother)');
xlabel('Frequency (Hz)');
ylabel('PSD (dB)');
%  Add a text box to display parameters for the report
caption2 = sprintf('Window: %d, Overlap: %d, NFFT: %d', window_length2, overlap2, nfft2);
annotation('textbox', [0.15, 0.0, 0.7, 0.05], 'String', caption2, 'FitBoxToText', 'on', 'EdgeColor', 'none');

suptitle('Task 1: Power Spectral Density Estimates');

%  ----------------------------------------------------------------------
%  4. Report Preparation (Text - Add to Your Report)
%  ----------------------------------------------------------------------

%  1.1 Figures:
%     - Include the generated figures in your report.
%     - In the figure captions, list the parameters used (as shown in the 'annotation' boxes).
%     - Explain and discuss the figures:
%       - Describe the main features of each spectrum (e.g., dominant peaks, noise level, smoothness).
%       - Relate the differences between the spectra to the parameter choices.
%       - Refer to Figure 3 and 4 from the "Introduction A1 (2).pdf" document [cite: 37, 43] to support your explanations.

%  1.2 Parameter Discussion:
%     - Discuss how window length, overlap, and NFFT affect the spectral estimates.
%     - Explain the trade-offs between frequency resolution and variance.
%     - Connect your observations to the theory from the "Introduction A1 (2).pdf" document[cite: 51, 54].
%     - For example:
%       - How did increasing the window length affect the frequency resolution?
%       - How did increasing the overlap reduce the variance (noise) in the spectrum?
%       - How did changing the NFFT affect the level of detail in the frequency domain?