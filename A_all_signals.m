%% Visualization - All Signals

% Empty, close and clear command window
clc; close all; clear;

% Change your dataname here
FILENAME = 'example_data_1_seated_slow_breathing.mat';

load(FILENAME)

% Define sample rate (Hz)
global FS
FS = 2000;

% Create time vector:
t = (0:length(data)-1)/FS;

%% ECG 

% see: https://se.mathworks.com/help/signal/ug/peak-analysis.html

ecg_raw = data(:,1);

% Center and remove baselinewander
ecg_no_wander = filtering(ecg_raw, FS,'low');

% Plot
figure
subplot(2,1,1)
plot(t,ecg_raw)
xlim([0 t(end)])
title('Raw Signal')
subplot(2,1,2)
plot(t,ecg_no_wander)
xlim([0 t(end)])
title('Baseline Wander Removed')
xlabel('Times [s]')


%% ECG - Heart Rate using Find Peaks

% See:
% https://se.mathworks.com/help/signal/ref/findpeaks.html
% https://se.mathworks.com/help/signal/ug/prominence.html

ecg_signal = ecg_no_wander;

% Parameters
min_height = 0.5;
min_dist = 0.5;
min_promn = 0;

ecg_peaks = peak_finder(ecg_no_wander,FS,min_dist,min_height,...
                                                  min_promn);
title('ECG Peaks')
                                              
            
ECG_HRbeat = ( ((ecg_peaks(end)-ecg_peaks(1))/(numel(ecg_peaks)-1)) ) * 60

%% HEART SOUND

hrt_sound_raw = data(:,2);

% Center the data
hrt_sound_center = (hrt_sound_raw - mean(hrt_sound_raw));

% Plot
figure
plot(hrt_sound_center)
title('Raw Heart Sound Signal')

%% HEART SOUND - Heart Rate using Find Peaks

% Change these, if peaks not visible
min_height = 0.1;
min_dist = 0.2;
min_promn = 0;

h_peaks = peak_finder(hrt_sound_center,FS,min_dist,min_height,min_promn);
title('Heart Sound Peaks')

HRTSOUND_HRbeat = 2*(((h_peaks(end)-h_peaks(1))/(numel(h_peaks)-1)))*60

%% PPG - Finger

PPG_raw = data(:,3);

% Center and remove baselinewander
PPG_no_wander = filtering(PPG_raw, FS,'low');

% Plot
figure
subplot(2,1,1)
plot(t,PPG_raw)
xlim([0 t(end)])
title('Raw Signal')
subplot(2,1,2)
plot(t,PPG_no_wander)
xlim([0 t(end)])
title('Baseline Wander Removed')

%% PPG - Heart Rate using Find Peaks

% Change these, if peaks not visible
min_height = 0.01;
min_dist = 0.75;
min_promn = 0;

ppg_peaks = peak_finder(PPG_no_wander,FS,min_dist,min_height,min_promn);
title('PPG Peaks')


PPG_HRbeatF = (((ppg_peaks(end)-ppg_peaks(1)) / (numel(ppg_peaks)-1)))*60

%% PPG - Toe 

PPG_raw = data(:,4);

% Center and remove baselinewander
PPG_no_wander = filtering(PPG_raw, FS,'low');

% Plot
figure
subplot(2,1,1)
plot(t,PPG_raw)
xlim([0 t(end)])
title('Raw Signal')
subplot(2,1,2)
plot(t,PPG_no_wander)
xlim([0 t(end)])
title('Baseline Wander Removed')

%% PPG - Heart Rate using Find Peaks

% Change these, if peaks not visible
min_height = 0.01;
min_dist = 0.75;
min_promn = 0;

ppg_peaks = peak_finder(PPG_no_wander,FS,min_dist,min_height,min_promn);
title('PPG Peaks')


PPG_HRbeatToe = (((ppg_peaks(end)-ppg_peaks(1)) / (numel(ppg_peaks)-1)))*60

%% Comparison

clc % Clears screen
ECG_HRbeat
HRTSOUND_HRbeat
PPG_HRbeatF
PPG_HRbeatToe


%% Functions below 

function peak_times = peak_finder(signal,FS,min_dist, ...
                                                      min_height,...
                                                      min_prominence)
    figure
    findpeaks(signal,FS,'MinPeakDistance',min_dist,...
        'MinPeakHeight',min_height,...
        'MinPeakProminence',min_prominence)
    [~, peak_times] = findpeaks(signal,FS,'MinPeakDistance',min_dist,...
        'MinPeakHeight',min_height,...
        'MinPeakProminence',min_prominence);
end

function cleaned_signal = filtering(signal, fs,choice)
    % Center the data
    signal = (signal - mean(signal));
    
    fn = fs/2;
    
    if strcmp(choice,'low') == 1
        fc = 0.5;
        [b,a] = butter(4,fc/fn,'low');
    elseif strcmp(choice,'high') == 1
        fc = 30;
        [b,a] = butter(4,fc/fn,'high');
    else
        error('Invalid filter type. Use: low or high')
    end
    
    cleaned_signal = zeros(size(signal));
    baseline = filtfilt(b,a,signal);
    for i = 1:length(signal(:,1))
        cleaned_signal(i,1)=signal(i,1)-baseline(i,1);
    end
end
