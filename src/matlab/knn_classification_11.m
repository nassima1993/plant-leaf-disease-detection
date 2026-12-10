%% KNN CLASSIFICATION
% Project: Potato Leaf Disease Detection
% Three-class classification using K-Nearest Neighbors.

clear;
clc;
close all;

%% 1. Define project paths

scriptFolder = fileparts(mfilename('fullpath'));
projectRoot = fileparts(fileparts(scriptFolder));

tablesPath = fullfile(projectRoot, 'results', 'tables');
figuresPath = fullfile(projectRoot, 'results', 'figures');
modelsPath = fullfile(projectRoot, 'results', 'models');

if ~isfolder(modelsPath)
    mkdir(modelsPath);
end

%% 2. Load training and testing datasets

trainFile = fullfile(tablesPath, 'training_features.csv');
testFile = fullfile(tablesPath, 'testing_features.csv');

if ~isfile(trainFile) || ~isfile(testFile)
    error('Training or testing file not found.');
end

trainData = readtable(trainFile);
testData = readtable(testFile);

%% 3. Prepare features and labels

featureNames = trainData.Properties.VariableNames(3:end);

if ~isequal(featureNames, testData.Properties.VariableNames(3:end))
    error('Training and testing features do not match.');
end

XTrain = trainData{:, 3:end};
XTest = testData{:, 3:end};

YTrain = categorical(string(trainData.Class));
YTest = categorical(string(testData.Class));

if any(~isfinite(XTrain(:))) || any(~isfinite(XTest(:)))
    error('Missing or invalid feature values detected.');
end

fprintf('===== KNN DATASET =====\n');
fprintf('Training images: %d\n', size(XTrain, 1));
fprintf('Testing images: %d\n', size(XTest, 1));
fprintf('Number of features: %d\n', size(XTrain, 2));

%% 4. Train KNN model

fprintf('\n===== KNN TRAINING =====\n');

knnModel = fitcknn( ...
    XTrain, YTrain, ...
    'NumNeighbors', 5, ...
    'Distance', 'euclidean', ...
    'Standardize', true, ...
    'Prior', 'uniform');

fprintf('KNN training completed successfully.\n');

%% 5. Predict testing labels

YPred = predict(knnModel, XTest);

%% 6. Calculate evaluation metrics

classNames = categories(YTrain);

confusionMatrix = confusionmat( ...
    YTest, YPred, 'Order', categorical(classNames));

truePositive = diag(confusionMatrix);
falseNegative = sum(confusionMatrix, 2) - truePositive;
falsePositive = sum(confusionMatrix, 1)' - truePositive;

precisionDenominator = truePositive + falsePositive;
recallDenominator = truePositive + falseNegative;

precision = zeros(size(truePositive));
recall = zeros(size(truePositive));
f1Score = zeros(size(truePositive));

validPrecision = precisionDenominator > 0;
validRecall = recallDenominator > 0;

precision(validPrecision) = ...
    truePositive(validPrecision) ./ precisionDenominator(validPrecision);

recall(validRecall) = ...
    truePositive(validRecall) ./ recallDenominator(validRecall);

f1Denominator = precision + recall;
validF1 = f1Denominator > 0;

f1Score(validF1) = ...
    2 .* precision(validF1) .* recall(validF1) ./ f1Denominator(validF1);

accuracy = sum(truePositive) / sum(confusionMatrix(:)) * 100;

%% 7. Display evaluation results

fprintf('\n===== KNN CLASSIFICATION RESULTS =====\n');
fprintf('Accuracy: %.2f%%\n', accuracy);

metricsTable = table( ...
    string(classNames), ...
    precision, ...
    recall, ...
    f1Score, ...
    'VariableNames', {'Class', 'Precision', 'Recall', 'F1Score'});

disp('Per-class evaluation metrics:');
disp(metricsTable);

%% 8. Display confusion matrix

figure('Name', 'KNN Confusion Matrix');

confusionchart(YTest, YPred);
title('KNN - Confusion Matrix');

%% 9. Save evaluation results

metricsFile = fullfile(tablesPath, 'knn_metrics.csv');
confusionFile = fullfile(tablesPath, 'knn_confusion_matrix.csv');

writetable(metricsTable, metricsFile);

confusionTable = array2table( ...
    confusionMatrix, ...
    'VariableNames', matlab.lang.makeValidName(classNames), ...
    'RowNames', matlab.lang.makeValidName(classNames));

writetable(confusionTable, confusionFile, 'WriteRowNames', true);

%% 10. Save trained model

modelFile = fullfile(modelsPath, 'knn_model.mat');

save(modelFile, 'knnModel', 'featureNames', 'classNames');

fprintf('\nMetrics saved: %s\n', metricsFile);
fprintf('Confusion matrix saved: %s\n', confusionFile);
fprintf('Trained model saved: %s\n', modelFile);

fprintf('\nKNN classification completed successfully.\n');
