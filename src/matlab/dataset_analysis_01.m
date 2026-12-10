%% =========================================================
% PROJECT: POTATO LEAF DISEASE DETECTION
% SCRIPT: 01_dataset_analysis.m
% PURPOSE: Initial analysis of the image dataset
% ==========================================================

clear;
clc;
close all;

%% 1. Define project paths

projectRoot = pwd;

datasetPath = fullfile(projectRoot, 'data', 'PlantVillage');
tablesPath = fullfile(projectRoot, 'results', 'tables');
figuresPath = fullfile(projectRoot, 'results', 'figures');

%% 2. Verify folders

if ~isfolder(datasetPath)
    error('Dataset folder does not exist.');
end

if ~isfolder(tablesPath)
    mkdir(tablesPath);
end

if ~isfolder(figuresPath)
    mkdir(figuresPath);
end

%% 3. Define disease classes

classes = {
    'Potato___Early_blight'
    'Potato___healthy'
    'Potato___Late_blight'
};

numberOfClasses = numel(classes);
imageCounts = zeros(numberOfClasses, 1);

%% 4. Count images in each class

for k = 1:numberOfClasses

    classPath = fullfile(datasetPath, classes{k});

    if ~isfolder(classPath)
        error('Missing class folder: %s', classes{k});
    end

    files = [
        dir(fullfile(classPath, '*.jpg'));
        dir(fullfile(classPath, '*.jpeg'));
        dir(fullfile(classPath, '*.png'));
    ];

    imageCounts(k) = numel(files);

end

%% 5. Calculate total and percentages

totalImages = sum(imageCounts);

if totalImages == 0
    error('No images were found in the dataset.');
end

classPercentages = (imageCounts / totalImages) * 100;

%% 6. Create summary table

datasetTable = table( ...
    classes, imageCounts, classPercentages, ...
    'VariableNames', ...
    {'Class', 'NumberOfImages', 'Percentage'});

disp('===== POTATO DATASET ANALYSIS =====');
disp(datasetTable);

fprintf('Total number of images: %d\n', totalImages);

%% 7. Plot class distribution

figure('Name', 'Potato Dataset Distribution');

bar(imageCounts);

xticks(1:numberOfClasses);
xticklabels({'Early Blight', 'Healthy', 'Late Blight'});

xlabel('Disease Class');
ylabel('Number of Images');
title('Distribution of Potato Leaf Images');

grid on;

%% 8. Save results

writetable(datasetTable, ...
    fullfile(tablesPath, 'dataset_analysis.csv'));

saveas(gcf, ...
    fullfile(figuresPath, 'dataset_distribution.png'));

fprintf('\nDataset analysis completed successfully.\n');
fprintf('Results saved in results/tables and results/figures.\n');
