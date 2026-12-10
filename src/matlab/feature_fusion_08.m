%% FEATURE FUSION - COLOR + TEXTURE
% Project: Potato Leaf Disease Detection
% Combine HSV color features and GLCM texture features.

clear;
clc;

%% 1. Define project paths

scriptFolder = fileparts(mfilename('fullpath'));
projectRoot = fileparts(fileparts(scriptFolder));

tablesPath = fullfile(projectRoot, 'results', 'tables');

colorFile = fullfile(tablesPath, 'color_features.csv');
textureFile = fullfile(tablesPath, 'texture_features.csv');

%% 2. Check that input files exist

if ~isfile(colorFile)
    error('Color features CSV file not found.');
end

if ~isfile(textureFile)
    error('Texture features CSV file not found.');
end

%% 3. Read both CSV files

colorTable = readtable(colorFile);
textureTable = readtable(textureFile);

fprintf('===== INPUT DATA =====\n');
fprintf('Color feature rows: %d\n', height(colorTable));
fprintf('Texture feature rows: %d\n', height(textureTable));

%% 4. Verify required columns

requiredColor = {'FileName', 'Class', ...
    'Mean_H', 'Mean_S', 'Mean_V', ...
    'Std_H', 'Std_S', 'Std_V'};

requiredTexture = {'FileName', 'Class', ...
    'Contrast', 'Correlation', 'Energy', 'Homogeneity'};

if ~all(ismember(requiredColor, colorTable.Properties.VariableNames))
    error('Missing columns in color_features.csv.');
end

if ~all(ismember(requiredTexture, textureTable.Properties.VariableNames))
    error('Missing columns in texture_features.csv.');
end

%% 5. Check duplicate image names

if numel(unique(string(colorTable.FileName))) ~= height(colorTable)
    error('Duplicate FileName values in color features.');
end

if numel(unique(string(textureTable.FileName))) ~= height(textureTable)
    error('Duplicate FileName values in texture features.');
end

%% 6. Match images using FileName and Class

colorTable.FileName = string(colorTable.FileName);
textureTable.FileName = string(textureTable.FileName);

colorTable.Class = string(colorTable.Class);
textureTable.Class = string(textureTable.Class);

% Check that both files contain the same images
if height(colorTable) ~= height(textureTable)
    error('The two files have different numbers of images.');
end

[isMatched, textureIndex] = ismember( ...
    colorTable.FileName, textureTable.FileName);

if ~all(isMatched)
    error('Some images do not have matching texture features.');
end

% Verify class labels for corresponding images
if any(colorTable.Class ~= textureTable.Class(textureIndex))
    error('Class mismatch detected between the two files.');
end

%% 7. Build the final feature matrix

textureMatched = textureTable(textureIndex, :);

finalTable = colorTable(:, requiredColor);

finalTable.Contrast = textureMatched.Contrast;
finalTable.Correlation = textureMatched.Correlation;
finalTable.Energy = textureMatched.Energy;
finalTable.Homogeneity = textureMatched.Homogeneity;

%% 8. Verify final matrix

fprintf('\n===== FEATURE FUSION RESULTS =====\n');
fprintf('Total images: %d\n', height(finalTable));
fprintf('Total features: %d\n', width(finalTable) - 2);
fprintf('Color features: 6\n');
fprintf('Texture features: 4\n');

disp('First five rows of the final feature matrix:');
disp(head(finalTable, 5));

%% 9. Save the final feature matrix

outputFile = fullfile(tablesPath, 'final_features.csv');

writetable(finalTable, outputFile);

fprintf('\nFinal feature matrix saved in:\n%s\n', outputFile);

fprintf('\nFeature fusion completed successfully.\n');
