%% RANDOM FOREST CLASSIFICATION
% Project: Potato Leaf Disease Detection
% Three-class classification using Random Forest.

clear;
clc;
close all;

%% 1. Define project paths

scriptFolder = fileparts(mfilename('fullpath'));
projectRoot = fileparts(fileparts(scriptFolder));

tablesPath = fullfile(projectRoot, 'results', 'tables');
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

fprintf('===== RANDOM FOREST DATASET =====\n');
fprintf('Training images: %d\n', size(XTrain, 1));
fprintf('Testing images: %d\n', size(XTest, 1));
fprintf('Number of features: %d\n', size(XTrain, 2));

%% 4. Calculate class weights

classNames = categories(YTrain);
classCounts = countcats(YTrain);

numberOfClasses = numel(classNames);
numberOfTrainingImages = numel(YTrain);

observationWeights = zeros(numberOfTrainingImages, 1);

fprintf('\n===== CLASS WEIGHTS =====\n');

for i = 1:numberOfClasses

    classWeight = numberOfTrainingImages / ...
        (numberOfClasses * classCounts(i));

    observationWeights(YTrain == classNames{i}) = classWeight;

    fprintf('%s: %d images, weight = %.3f\n', ...
        classNames{i}, classCounts(i), classWeight);
end

%% 5. Train Random Forest model

fprintf('\n===== RANDOM FOREST TRAINING =====\n');

rng(42);

YTrainCell = cellstr(string(YTrain));

numberOfTrees = 100;

rfModel = TreeBagger( ...
    numberOfTrees, ...
    XTrain, ...
    YTrainCell, ...
    'Method', 'classification', ...
    'NumPredictorsToSample', 3, ...
    'MinLeafSize', 1, ...
    'OOBPrediction', 'on', ...
    'Weights', observationWeights);

fprintf('Random Forest training completed successfully.\n');
fprintf('Number of trees: %d\n', numberOfTrees);

%% 6. Predict testing labels

YPredCell = predict(rfModel, XTest);

YPred = categorical(string(YPredCell), classNames);

%% 7. Calculate confusion matrix

confusionMatrix = confusionmat( ...
    YTest, YPred, 'Order', categorical(classNames));

truePositive = diag(confusionMatrix);
falseNegative = sum(confusionMatrix, 2) - truePositive;
falsePositive = sum(confusionMatrix, 1)' - truePositive;

%% 8. Calculate evaluation metrics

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
macroF1 = mean(f1Score) * 100;

%% 9. Display results

fprintf('\n===== RANDOM FOREST CLASSIFICATION RESULTS =====\n');
fprintf('Accuracy: %.2f%%\n', accuracy);
fprintf('Macro-F1: %.2f%%\n', macroF1);

metricsTable = table( ...
    string(classNames), ...
    precision, ...
    recall, ...
    f1Score, ...
    'VariableNames', {'Class', 'Precision', 'Recall', 'F1Score'});

disp('Per-class evaluation metrics:');
disp(metricsTable);

%% 10. Display confusion matrix

figure('Name', 'Random Forest Confusion Matrix');

confusionchart(YTest, YPred);
title('Random Forest - Confusion Matrix');

%% 11. Save evaluation results

metricsFile = fullfile(tablesPath, 'random_forest_metrics.csv');
confusionFile = fullfile(tablesPath, 'random_forest_confusion_matrix.csv');

writetable(metricsTable, metricsFile);

confusionTable = array2table( ...
    confusionMatrix, ...
    'VariableNames', matlab.lang.makeValidName(classNames), ...
    'RowNames', matlab.lang.makeValidName(classNames));

writetable(confusionTable, confusionFile, 'WriteRowNames', true);

%% 12. Save trained model

modelFile = fullfile(modelsPath, 'random_forest_model.mat');

save(modelFile, 'rfModel', 'featureNames', 'classNames');

fprintf('\nMetrics saved: %s\n', metricsFile);
fprintf('Confusion matrix saved: %s\n', confusionFile);
fprintf('Trained model saved: %s\n', modelFile);

fprintf('\nRandom Forest classification completed successfully.\n');
