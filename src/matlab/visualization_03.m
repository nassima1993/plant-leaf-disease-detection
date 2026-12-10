
%% =========================================================
% PROJECT: POTATO LEAF DISEASE DETECTION
% SCRIPT: visualization_03.m
% PURPOSE: Visualize representative images from each class
%% =========================================================

clear;
clc;
close all;

%% 1. Define project and dataset paths

projectRoot = fileparts(fileparts(pwd));

datasetPath = fullfile(projectRoot, 'data', 'PlantVillage');

% Verify dataset path
if ~isfolder(datasetPath)
    error('Dataset folder not found: %s', datasetPath);
end

fprintf('Dataset path: %s\n', datasetPath);

%% 2. Define disease classes

classes = {
    'Potato___Early_blight'
    'Potato___healthy'
    'Potato___Late_blight'
};

classLabels = {
    'Early Blight'
    'Healthy'
    'Late Blight'
};

%% 3. Define supported image formats

extensions = {'.jpg', '.jpeg', '.png', '.bmp', '.tif', '.tiff'};

%% 4. Create visualization

figure('Name', 'Potato Leaf Dataset - Visual Inspection', ...
       'NumberTitle', 'off');

for k = 1:numel(classes)

    classPath = fullfile(datasetPath, classes{k});

    if ~isfolder(classPath)
        error('Class folder not found: %s', classPath);
    end

    % Get all files inside the class folder
    allFiles = dir(classPath);
    allFiles = allFiles(~[allFiles.isdir]);

    % Filter supported image formats
    validFiles = allFiles([]);

    for i = 1:numel(allFiles)

        [~, ~, ext] = fileparts(allFiles(i).name);

        if any(strcmpi(ext, extensions))
            validFiles(end+1,1) = allFiles(i);
        end
    end

    % Verify number of available images
    if numel(validFiles) < 3
        error('Not enough images in class: %s', classes{k});
    end

    fprintf('%s: %d images found.\n', ...
            classLabels{k}, numel(validFiles));

    % Select three images
    selectedIndices = round(linspace(1, numel(validFiles), 3));

    for j = 1:3

        imagePath = fullfile(classPath, ...
            validFiles(selectedIndices(j)).name);

        % Read original image
        img = imread(imagePath);

        % Display image
        subplot(3, 3, (k-1)*3 + j);

        imshow(img);

        title(sprintf('%s - Image %d', ...
              classLabels{k}, j), ...
              'Interpreter', 'none');

    end
end

%% 5. Add general title

sgtitle('Visual Inspection of Potato Leaf Images');

fprintf('\nVisual inspection completed successfully.\n');
fprintf('Nine images displayed successfully.\n');
