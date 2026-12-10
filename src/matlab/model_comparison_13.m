%% MODEL COMPARISON
% Project: Potato Leaf Disease Detection
% Comparison of SVM, KNN and Random Forest.

clear;
clc;
close all;

%% 1. Define project paths

scriptFolder = fileparts(mfilename('fullpath'));
projectRoot = fileparts(fileparts(scriptFolder));

tablesPath = fullfile(projectRoot, 'results', 'tables');
figuresPath = fullfile(projectRoot, 'results', 'figures');

if ~isfolder(figuresPath)
    mkdir(figuresPath);
end

%% 2. Load evaluation metrics

svmFile = fullfile(tablesPath, 'svm_metrics.csv');
knnFile = fullfile(tablesPath, 'knn_metrics.csv');
rfFile = fullfile(tablesPath, 'random_forest_metrics.csv');

if ~isfile(svmFile) || ~isfile(knnFile) || ~isfile(rfFile)
    error('One or more model metrics files are missing.');
end

svmData = readtable(svmFile);
knnData = readtable(knnFile);
rfData = readtable(rfFile);

%% 3. Calculate Macro-F1 for each model

svmMacroF1 = mean(svmData.F1Score) * 100;
knnMacroF1 = mean(knnData.F1Score) * 100;
rfMacroF1 = mean(rfData.F1Score) * 100;

%% 4. Define model performance

modelNames = ["SVM"; "KNN"; "Random Forest"];

accuracy = [96.28; 92.79; 95.35];

macroF1 = [
    svmMacroF1;
    knnMacroF1;
    rfMacroF1
];

%% 5. Create comparison table

comparisonTable = table( ...
    modelNames, ...
    accuracy, ...
    macroF1, ...
    'VariableNames', {'Model', 'Accuracy_Percent', 'MacroF1_Percent'});

fprintf('\n===== MODEL COMPARISON =====\n');
disp(comparisonTable);

%% 6. Identify the best model using Macro-F1

[bestScore, bestIndex] = max(macroF1);

fprintf('\n===== BEST MODEL =====\n');
fprintf('Best model: %s\n', modelNames(bestIndex));
fprintf('Macro-F1: %.2f%%\n', bestScore);

%% 7. Plot Accuracy comparison

figure('Name', 'Accuracy Comparison');

bar(accuracy);

set(gca, 'XTickLabel', cellstr(modelNames));
ylabel('Accuracy (%)');
xlabel('Classification Models');
title('Accuracy Comparison');
ylim([0 100]);
grid on;

saveas(gcf, fullfile(figuresPath, 'model_accuracy_comparison.png'));

%% 8. Plot Macro-F1 comparison

figure('Name', 'Macro-F1 Comparison');

bar(macroF1);

set(gca, 'XTickLabel', cellstr(modelNames));
ylabel('Macro-F1 (%)');
xlabel('Classification Models');
title('Macro-F1 Comparison');
ylim([0 100]);
grid on;

saveas(gcf, fullfile(figuresPath, 'model_macro_f1_comparison.png'));

%% 9. Save comparison table

comparisonFile = fullfile(tablesPath, 'model_comparison.csv');

writetable(comparisonTable, comparisonFile);

fprintf('\n===== SAVED FILES =====\n');
fprintf('Comparison table: %s\n', comparisonFile);
fprintf('Accuracy graph saved successfully.\n');
fprintf('Macro-F1 graph saved successfully.\n');

fprintf('\nModel comparison completed successfully.\n');
