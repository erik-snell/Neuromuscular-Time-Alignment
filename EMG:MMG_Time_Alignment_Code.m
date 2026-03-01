%load in data
filepath = '' %insert file path

channel = importdata (''); %insert text file

% EMG = channel 2; MMG = channel 4
raw_EMG = channel (:,2);
raw_MMG = channel (:,4)

%2000Hz
sampling_rate = 2000;
minute = 60;

trial_length = length (raw_EMG);

time_vector = (0:trial_length-1)' / sampling_rate / minute;

EMG_matrix = [time_vector,raw_EMG]
MMG_matrix = [time_vector,raw_MMG]

writematrix(EMG_matrix, 'EMG.txt', 'Delimiter', 'tab');  % Tab-delimited
writematrix(MMG_matrix, 'MMG.txt', 'Delimiter', 'tab');  % Tab-delimited



