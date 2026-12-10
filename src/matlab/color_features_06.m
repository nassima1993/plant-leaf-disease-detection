%% =========================================================
% PROJECT: POTATO LEAF DISEASE DETECTION
% SCRIPT: color_features_06.m
% PURPOSE: Extract color features from all images
%% =========================================================

clear;
clc;
close all;

%% 1. Define project paths

projectRoot = 'C:\Users\DELL\Desktop\M2-IISE\S1\FPGA, VHDL ET TRAITEMENT DE SIGNAL NUMERIQUE\plant-leaf-disease-detection';

datasetPath = fullfile(projectRoot, 'data', 'PlantVillage');
tablesPath = fullfile(projectRoot, 'results', 'tables');

if ~isfolder(datasetPath)
    error('Dataset folder not found: %s', datasetPath);
end

if ~isfolder(tablesPath)
    mkdir(tablesPath);
end

%% 2. Define classes and image extensions

classes = {
    'Potato___Early_blight'
    'Potato___healthy'
    'Potato___Late_blight'
};

extensions = {'.jpg', '.jpeg', '.png', '.bmp', '.tif', '.tiff'};

%% 3. Initialize feature storage

fileNames = {};
classNames = {};

meanH = [];
meanS = [];
meanV = [];

stdH = [];
stdS = [];
stdV = [];

%% 4. Process all images

fprintf('===== COLOR FEATURE EXTRACTION =====\n');

for k = 1:numel(classes)

    classPath = fullfile(datasetPath, classes{k});

    if ~isfolder(classPath)
        error('Missing class folder: %s', classes{k});
    end

    allFiles = dir(classPath);
    allFiles = allFiles(~[allFiles.isdir]);

    classCount = 0;

    for i = 1:numel(allFiles)

        [~, ~, ext] = fileparts(allFiles(i).name);

        if ~any(strcmpi(ext, extensions))
            continue;
        end

        %% Read image

        imagePath = fullfile(classPath, allFiles(i).name);
        rgbImage = imread(imagePath);

        % Ensure RGB format
        if ndims(rgbImage) == 2
            rgbImage = repmat(rgbImage, [1 1 3]);
        elseif size(rgbImage, 3) == 4
            rgbImage = rgbImage(:,:,1:3);
        end

        %% Convert RGB to HSV

        hsvImage = rgb2hsv(rgbImage);

        H = hsvImage(:,:,1);
        S = hsvImage(:,:,2);
        V = hsvImage(:,:,3);

        %% Calculate color features

        fileNames{end+1,1} = allFiles(i).name;
        classNames{end+1,1} = classes{k};

        meanH(end+1,1) = mean(H(:));
        meanS(end+1,1) = mean(S(:));
        meanV(end+1,1) = mean(V(:));

        stdH(end+1,1) = std(H(:));
        stdS(end+1,1) = std(S(:));
        stdV(end+1,1) = std(V(:));

        classCount = classCount + 1;

    end

    fprintf('%s: %d images processed.\n', ...
            classes{k}, classCount);

end

%% 5. Create feature table

colorFeaturesTable = table( ...
    fileNames, classNames, ...
    meanH, meanS, meanV, ...
    stdH, stdS, stdV, ...
    'VariableNames', { ...
    'FileName', 'Class', ...
    'Mean_H', 'Mean_S', 'Mean_V', ...
    'Std_H', 'Std_S', 'Std_V'});

%% 6. Display results

fprintf('\n===== COLOR FEATURES RESULTS =====\n');

fprintf('Total images processed: %d\n', ...
        height(colorFeaturesTable));

disp(colorFeaturesTable(1:min(5,height(colorFeaturesTable)), :));

%% 7. Save results

outputFile = fullfile(tablesPath, 'color_features.csv');

writetable(colorFeaturesTable, outputFile);

fprintf('\nColor feature extraction completed successfully.\n');
fprintf('Results saved in: %s\n', outputFile);
