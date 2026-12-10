%% SVM CLASSIFICATION
% Project: Potato Leaf Disease Detection
% Three-class classification using SVM with RBF kernel.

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

fprintf('===== SVM DATASET =====\n');
fprintf('Training images: %d\n', size(XTrain, 1));
fprintf('Testing images: %d\n', size(XTest, 1));
fprintf('Number of features: %d\n', size(XTrain, 2));

%% 4. Calculate class weights

classNames = categories(YTrain);
classCounts = countcats(YTrain);

numberOfClasses = numel(classNames);
numberOfTrainingImages = numel(YTrain);

observationWeights = zeros(numberOfTrainingImages, 1);

for i = 1:numberOfClasses

    classWeight = numberOfTrainingImages / ...
        (numberOfClasses * classCounts(i));

    observationWeights(YTrain == classNames{i}) = classWeight;

    fprintf('%s: %d images, weight = %.3f\n', ...
        classNames{i}, classCounts(i), classWeight);
end

%% 5. Create and train SVM model

fprintf('\n===== SVM TRAINING =====\n');

svmTemplate = templateSVM( ...
    'KernelFunction', 'rbf', ...
    'KernelScale', 'auto', ...
    'Standardize', true);

svmModel = fitcecoc( ...
    XTrain, YTrain, ...
    'Learners', svmTemplate, ...
    'Coding', 'onevsone', ...
    'Weights', observationWeights);

fprintf('SVM training completed successfully.\n');

%% 6. Predict testing labels

YPred = predict(svmModel, XTest);

%% 7. Calculate evaluation metrics

confusionMatrix = confusionmat( ...
    YTest, YPred, 'Order', categorical(classNames));

truePositive = diag(confusionMatrix);
falseNegative = sum(confusionMatrix, 2) - truePositive;
falsePositive = sum(confusionMatrix, 1)' - truePositive;

precision = truePositive ./ (truePositive + falsePositive);
recall = truePositive ./ (truePositive + falseNegative);

f1Score = 2 * (precision .* recall) ./ (precision + recall);

% Handle divisions by zero
precision((truePositive + falsePositive) == 0) = 0;
recall((truePositive + falseNegative) == 0) = 0;
f1Score(isnan(f1Score)) = 0;

accuracy = sum(truePositive) / sum(confusionMatrix(:)) * 100;
%% 8. Display results

fprintf('\n===== SVM CLASSIFICATION RESULTS =====\n');
fprintf('Accuracy: %.2f%%\n', accuracy);

metricsTable = table( ...
    string(classNames), ...
    precision, ...
    recall, ...
    f1Score, ...
    'VariableNames', {'Class', 'Precision', 'Recall', 'F1Score'});

disp('Per-class evaluation metrics:');
disp(metricsTable);

%% 9. Display confusion matrix

figure('Name', 'SVM Confusion Matrix');

confusionchart(YTest, YPred);
title('SVM - Confusion Matrix');

%% 10. Save evaluation results

metricsFile = fullfile(tablesPath, 'svm_metrics.csv');
confusionFile = fullfile(tablesPath, 'svm_confusion_matrix.csv');

writetable(metricsTable, metricsFile);

confusionTable = array2table( ...
    confusionMatrix, ...
    'VariableNames', matlab.lang.makeValidName(classNames), ...
    'RowNames', matlab.lang.makeValidName(classNames));

writetable(confusionTable, confusionFile, 'WriteRowNames', true);

%% 11. Save trained model

modelFile = fullfile(modelsPath, 'svm_model.mat');

save(modelFile, 'svmModel', 'featureNames', 'classNames');

fprintf('\nMetrics saved: %s\n', metricsFile);
fprintf('Confusion matrix saved: %s\n', confusionFile);
fprintf('Trained model saved: %s\n', modelFile);

fprintf('\nSVM classification completed successfully.\n');
