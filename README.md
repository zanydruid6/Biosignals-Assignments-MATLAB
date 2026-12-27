# Biosignals Assignments (MATLAB)

Coursework scripts by Hafizur Rahman Chowdhury (BBT.HTI.501 Processing of Biosignals).

## Contents
- `A1-Task1-Welch-PSD.m` (original `a1.m`): Welch power spectrum of EEG, noisy set (window 128, overlap 0, nfft 128) vs smooth set (256, 192, 512).
- `A1-Task2-Spectrogram.m` (original `a1_3.m`): EEG spectrogram, two parameter sets (128/64/256 and 256/192/512).
- `A1.mlx`: Live Script assignment brief and worked spectral analysis.
- `A1_Final.m`: combined Welch plus spectrogram draft. Note: it loads a placeholder `your_ecg_data.mat` / `ecg_signal`, so edit before running.
- `A2.m` plus `A2_data.mat`: depth of anesthesia from EEG power spectrum. Data: 64,512 EEG samples, 504 s at 125 Hz, BIS every 5 s, before/after annotations. Highpass 0.5 Hz, spectral entropy in 5 s windows with 50% overlap, plotted as 100*H against BIS.
- `A_all_signals.m`: seated slow breathing visualisation at 2000 Hz, ECG, heart sound, finger and toe PPG peak based heart rates. Needs `example_data_1_seated_slow_breathing.mat` (in the Seated-Slow-Breathing-Biosignals repo).

## Known issues, read before running
- A1 scripts set `fs = 1000` as a placeholder and load EEG lab files by their original spaced names. The EEG lab recordings packaged earlier are 200 Hz, so set fs and the filename to match your data or frequencies will be wrong.
- Missing course helpers not in this upload: `entropy_eeg.m` and `spectral_entropy.m` (needed by A2.m), `filtering.m` and `peak_finder.m` (needed by A_all_signals.m).
- `A2_data.mat` appears to be course provided data. Check course rules before redistributing it publicly.
- Educational coursework, not clinical software.
