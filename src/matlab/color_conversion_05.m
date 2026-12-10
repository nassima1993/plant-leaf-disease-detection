%% =========================================================
% PROJECT: POTATO LEAF DISEASE DETECTION
% SCRIPT: color_conversion_05.m
% PURPOSE: RGB to HSV and Grayscale conversion
%% =========================================================

clear;
clc;
close all;

%% 1. Define paths

projectRoot = fileparts(fileparts(pwd));

datasetPath = fullfile(projectRoot, 'data', 'PlantVillage');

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

%% 2. Select one image from each class

figure('Name', 'Color Space Conversion', ...
    'NumberTitle', 'off');

for k = 1:numel(classes)

    classPath = fullfile(datasetPath, classes{k});

    files = dir(classPath);
    files = files(~[files.isdir]);

    % Find first supported image
    selectedImage = '';

    for i = 1:numel(files)

        [~, ~, ext] = fileparts(files(i).name);

        if any(strcmpi(ext, ...
                {'.jpg','.jpeg','.png','.bmp','.tif','.tiff'}))

            selectedImage = files(i).name;
            break;
        end
    end

    if isempty(selectedImage)
        error('No image found in class: %s', classes{k});
    end

    %% 3. Read original RGB image

    imagePath = fullfile(classPath, selectedImage);
    rgbImage = imread(imagePath);

    % Ensure RGB format
    if ndims(rgbImage) == 2
        rgbImage = repmat(rgbImage, [1 1 3]);
    elseif size(rgbImage,3) == 4
        rgbImage = rgbImage(:,:,1:3);
    end

    %% 4. Convert RGB to HSV and Grayscale

    hsvImage = rgb2hsv(rgbImage);
    grayImage = rgb2gray(rgbImage);

    %% 5. Display results

    subplot(3,3,(k-1)*3 + 1);
    imshow(rgbImage);
    title([classLabels{k} ' - RGB']);

    subplot(3,3,(k-1)*3 + 2);
    imshow(hsvImage);
    title([classLabels{k} ' - HSV']);

    subplot(3,3,(k-1)*3 + 3);
    imshow(grayImage);
    title([classLabels{k} ' - Grayscale']);

end

%% 6. Final message

sgtitle('RGB, HSV and Grayscale Comparison');

fprintf('Color conversion completed successfully.\n');
fprintf('Three images converted from each class.\n');
