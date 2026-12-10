%% TEXTURE FEATURE EXTRACTION USING GLCM
% Project: Potato Leaf Disease Detection
% Features: Contrast, Correlation, Energy, Homogeneity

clear;
clc;

%% 1. Define project paths

scriptFolder = fileparts(mfilename('fullpath'));
projectRoot = fileparts(fileparts(scriptFolder));

datasetPath = fullfile(projectRoot, 'data', 'PlantVillage');
outputPath = fullfile(projectRoot, 'results', 'tables');

if ~isfolder(outputPath)
    mkdir(outputPath);
end

classes = {
    'Potato___Early_blight'
    'Potato___healthy'
    'Potato___Late_blight'
};

extensions = {'.jpg', '.jpeg', '.png', '.bmp', '.tif', '.tiff'};

%% 2. Configure GLCM

% Four directions: 0, 45, 90 and 135 degrees
offsets = [
     0  1
    -1  1
    -1  0
    -1 -1
];

numLevels = 8;

%% 3. Initialize results

fileNames = {};
classLabels = {};

contrastValues = [];
correlationValues = [];
energyValues = [];
homogeneityValues = [];

totalProcessed = 0;

%% 4. Process all images

fprintf('===== TEXTURE FEATURE EXTRACTION =====\n');

for c = 1:length(classes)

    className = classes{c};
    classPath = fullfile(datasetPath, className);

    if ~isfolder(classPath)
        error('Class folder not found: %s', classPath);
    end

    % Find images with supported extensions
    imageFiles = [];

    for e = 1:length(extensions)
        currentFiles = dir(fullfile(classPath, ...
            ['*' extensions{e}]));
        imageFiles = [imageFiles; currentFiles]; %#ok<AGROW>
    end

    for k = 1:length(imageFiles)

        imagePath = fullfile(classPath, imageFiles(k).name);

        % Read image
        img = imread(imagePath);

        % Convert image to grayscale
        if ndims(img) == 2
            grayImage = img;

        elseif size(img, 3) == 4
            grayImage = rgb2gray(img(:, :, 1:3));

        else
            grayImage = rgb2gray(img);
        end

        % Ensure uint8 format
        grayImage = im2uint8(grayImage);

        % Calculate GLCM in four directions
        glcm = graycomatrix(grayImage, ...
            'Offset', offsets, ...
            'NumLevels', numLevels, ...
            'Symmetric', true);

        % Extract texture properties
        stats = graycoprops(glcm, ...
            {'Contrast', 'Correlation', ...
             'Energy', 'Homogeneity'});

        % Average the four directional values
        contrast = mean(stats.Contrast);
        correlation = mean(stats.Correlation);
        energy = mean(stats.Energy);
        homogeneity = mean(stats.Homogeneity);

        % Store results
        fileNames{end+1, 1} = imageFiles(k).name;
        classLabels{end+1, 1} = className;

        contrastValues(end+1, 1) = contrast;
        correlationValues(end+1, 1) = correlation;
        energyValues(end+1, 1) = energy;
        homogeneityValues(end+1, 1) = homogeneity;

        totalProcessed = totalProcessed + 1;

    end

    fprintf('%s: %d images processed.\n', ...
        className, length(imageFiles));

end

%% 5. Create feature table

textureTable = table( ...
    fileNames, ...
    classLabels, ...
    contrastValues, ...
    correlationValues, ...
    energyValues, ...
    homogeneityValues, ...
    'VariableNames', { ...
    'FileName', ...
    'Class', ...
    'Contrast', ...
    'Correlation', ...
    'Energy', ...
    'Homogeneity'});

%% 6. Save results

outputFile = fullfile(outputPath, 'texture_features.csv');

writetable(textureTable, outputFile);

%% 7. Display summary

fprintf('\n===== TEXTURE FEATURES RESULTS =====\n');

fprintf('Total images processed: %d\n', totalProcessed);

fprintf('\nFirst five feature rows:\n');
disp(textureTable(1:min(5, height(textureTable)), :));

fprintf('\nResults saved in:\n%s\n', outputFile);

fprintf('\nTexture feature extraction completed successfully.\n');
