
%% =========================================================
% PROJECT: POTATO LEAF DISEASE DETECTION
% SCRIPT: image_dimensions_04.m
% PURPOSE: Analyze original image dimensions
%% =========================================================

clear;
clc;
close all;

%% 1. Define paths

projectRoot = fileparts(fileparts(pwd));

datasetPath = fullfile(projectRoot, 'data', 'PlantVillage');
tablesPath = fullfile(projectRoot, 'results', 'tables');

if ~isfolder(datasetPath)
    error('Dataset folder not found: %s', datasetPath);
end

%% 2. Define classes and extensions

classes = {
    'Potato___Early_blight'
    'Potato___healthy'
    'Potato___Late_blight'
};

extensions = {'.jpg', '.jpeg', '.png', '.bmp', '.tif', '.tiff'};

%% 3. Initialize results

fileNames = {};
classNames = {};
imageWidths = [];
imageHeights = [];
imageChannels = [];

%% 4. Analyze image dimensions

fprintf('===== ORIGINAL IMAGE DIMENSIONS =====\n');

for k = 1:numel(classes)

    classPath = fullfile(datasetPath, classes{k});

    allFiles = dir(classPath);
    allFiles = allFiles(~[allFiles.isdir]);

    for i = 1:numel(allFiles)

        [~, ~, ext] = fileparts(allFiles(i).name);

        if ~any(strcmpi(ext, extensions))
            continue;
        end

        imagePath = fullfile(classPath, allFiles(i).name);

        img = imread(imagePath);

        fileNames{end+1,1} = allFiles(i).name;
        classNames{end+1,1} = classes{k};

        imageHeights(end+1,1) = size(img,1);
        imageWidths(end+1,1) = size(img,2);

        if ndims(img) == 2
            imageChannels(end+1,1) = 1;
        else
            imageChannels(end+1,1) = size(img,3);
        end

    end

    fprintf('Analyzed class: %s\n', classes{k});

end

%% 5. Create detailed dimensions table

dimensionsTable = table( ...
    fileNames, classNames, imageWidths, ...
    imageHeights, imageChannels, ...
    'VariableNames', ...
    {'FileName','Class','Width','Height','Channels'});

%% 6. Calculate unique dimensions

dimensionPairs = [imageWidths, imageHeights];

[uniqueDimensions, ~, groupIndices] = unique(dimensionPairs, 'rows');

dimensionCounts = accumarray(groupIndices, 1);

dimensionsSummary = table( ...
    uniqueDimensions(:,1), ...
    uniqueDimensions(:,2), ...
    dimensionCounts, ...
    'VariableNames', {'Width','Height','NumberOfImages'});

%% 7. Display results

fprintf('\n===== DIMENSIONS SUMMARY =====\n');

disp(dimensionsSummary);

fprintf('Total images analyzed: %d\n', height(dimensionsTable));
fprintf('Number of different dimensions: %d\n', ...
    height(dimensionsSummary));

%% 8. Save results

if ~isfolder(tablesPath)
    mkdir(tablesPath);
end

writetable(dimensionsTable, ...
    fullfile(tablesPath, 'image_dimensions_details.csv'));

writetable(dimensionsSummary, ...
    fullfile(tablesPath, 'image_dimensions_summary.csv'));

fprintf('\nDimension analysis completed successfully.\n');
fprintf('Results saved in results/tables.\n');
