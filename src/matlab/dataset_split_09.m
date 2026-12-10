%% DATASET SPLITTING - TRAINING AND TESTING
% Project: Potato Leaf Disease Detection
% Stratified 80/20 split.

clear;
clc;

%% 1. Define project paths

scriptFolder = fileparts(mfilename('fullpath'));
projectRoot = fileparts(fileparts(scriptFolder));

tablesPath = fullfile(projectRoot, 'results', 'tables');

inputFile = fullfile(tablesPath, 'final_features.csv');

%% 2. Check input file

if ~isfile(inputFile)
    error('Final feature matrix not found.');
end

%% 3. Load feature matrix

data = readtable(inputFile);

fprintf('===== DATASET INFORMATION =====\n');
fprintf('Total images: %d\n', height(data));

%% 4. Separate features and labels

X = data{:, 3:end};
Y = categorical(string(data.Class));

% Check for missing or invalid values
if any(~isfinite(X(:)))
    error('Feature matrix contains missing or invalid values.');
end

if any(isundefined(Y))
    error('Some class labels are missing.');
end

%% 5. Display original class distribution

classNames = categories(Y);

fprintf('\n===== ORIGINAL CLASS DISTRIBUTION =====\n');

for i = 1:numel(classNames)
    count = sum(Y == classNames{i});
    fprintf('%s: %d images\n', classNames{i}, count);
end

%% 6. Stratified train/test split

rng(42); % Reproducible random split

cv = cvpartition(Y, 'HoldOut', 0.20);

trainIdx = training(cv);
testIdx = test(cv);

XTrain = X(trainIdx, :);
YTrain = Y(trainIdx);

XTest = X(testIdx, :);
YTest = Y(testIdx);

%% 7. Display split results

fprintf('\n===== SPLITTING RESULTS =====\n');
fprintf('Training images: %d (%.2f%%)\n', ...
    sum(trainIdx), 100 * mean(trainIdx));

fprintf('Testing images: %d (%.2f%%)\n', ...
    sum(testIdx), 100 * mean(testIdx));

%% 8. Display class distribution in each set

fprintf('\n===== TRAINING CLASS DISTRIBUTION =====\n');

for i = 1:numel(classNames)
    count = sum(YTrain == classNames{i});
    fprintf('%s: %d images\n', classNames{i}, count);
end

fprintf('\n===== TESTING CLASS DISTRIBUTION =====\n');

for i = 1:numel(classNames)
    count = sum(YTest == classNames{i});
    fprintf('%s: %d images\n', classNames{i}, count);
end

%% 9. Save training and testing datasets

trainTable = data(trainIdx, :);
testTable = data(testIdx, :);

trainFile = fullfile(tablesPath, 'training_features.csv');
testFile = fullfile(tablesPath, 'testing_features.csv');

writetable(trainTable, trainFile);
writetable(testTable, testFile);

fprintf('\nTraining dataset saved:\n%s\n', trainFile);

fprintf('\nTesting dataset saved:\n%s\n', testFile);

fprintf('\nDataset splitting completed successfully.\n');
