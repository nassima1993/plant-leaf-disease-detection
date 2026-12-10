%% =========================================================
% PROJECT: POTATO LEAF DISEASE DETECTION
% SCRIPT: image_quality_02.m
% PURPOSE: Verify image readability and quality
%% =========================================================

clear;
clc;
close all;

%% 1. Define paths

projectRoot = pwd;
datasetPath = fullfile(projectRoot, 'data', 'PlantVillage');
tablesPath = fullfile(projectRoot, 'results', 'tables');

if ~isfolder(datasetPath)
    error('Dataset folder does not exist. Check the project path.');
end

if ~isfolder(tablesPath)
    mkdir(tablesPath);
end

%% 2. Define classes and supported formats

classes = {
    'Potato___Early_blight'
    'Potato___healthy'
    'Potato___Late_blight'
};

extensions = {'.jpg', '.jpeg', '.png', '.bmp', ...
              '.tif', '.tiff'};

%% 3. Initialize results

fileNames = {};
classNames = {};
imageStatus = {};
imageFormats = {};
imageWidths = [];
imageHeights = [];
imageChannels = [];

%% 4. Inspect every image

fprintf('===== IMAGE QUALITY VERIFICATION =====\n');

for k = 1:numel(classes)

    classPath = fullfile(datasetPath, classes{k});

    if ~isfolder(classPath)
        error('Missing class folder: %s', classes{k});
    end

    files = dir(classPath);
    files = files(~[files.isdir]);

    for i = 1:numel(files)

        [~, ~, ext] = fileparts(files(i).name);

        if ~ismember(lower(ext), extensions)
            continue;
        end

        filePath = fullfile(classPath, files(i).name);

        fileNames{end+1,1} = files(i).name;
        classNames{end+1,1} = classes{k};
        imageFormats{end+1,1} = lower(ext);

        try
            img = imread(filePath);

            imageStatus{end+1,1} = 'Readable';

            imageHeights(end+1,1) = size(img,1);
            imageWidths(end+1,1) = size(img,2);

            if ndims(img) == 2
                imageChannels(end+1,1) = 1;
            else
                imageChannels(end+1,1) = size(img,3);
            end

        catch
            imageStatus{end+1,1} = 'Unreadable';

            imageHeights(end+1,1) = NaN;
            imageWidths(end+1,1) = NaN;
            imageChannels(end+1,1) = NaN;
        end

    end

    fprintf('Checked class: %s\n', classes{k});

end

%% 5. Create detailed report

qualityTable = table( ...
    fileNames, classNames, imageFormats, imageStatus, ...
    imageWidths, imageHeights, imageChannels, ...
    'VariableNames', ...
    {'FileName','Class','Format','Status', ...
     'Width','Height','Channels'});

%% 6. Calculate statistics

totalChecked = height(qualityTable);

readableCount = sum(strcmp(qualityTable.Status, 'Readable'));
unreadableCount = sum(strcmp(qualityTable.Status, 'Unreadable'));

fprintf('\n===== QUALITY VERIFICATION RESULTS =====\n');
fprintf('Total images checked: %d\n', totalChecked);
fprintf('Readable images: %d\n', readableCount);
fprintf('Unreadable images: %d\n', unreadableCount);

%% 7. Save detailed report

writetable(qualityTable, ...
    fullfile(tablesPath, 'image_quality_details.csv'));

%% 8. Create summary by class

summaryClasses = {};
summaryTotal = [];
summaryReadable = [];
summaryUnreadable = [];

for k = 1:numel(classes)

    idx = strcmp(qualityTable.Class, classes{k});

    summaryClasses{end+1,1} = classes{k};
    summaryTotal(end+1,1) = sum(idx);

    summaryReadable(end+1,1) = ...
        sum(idx & strcmp(qualityTable.Status, 'Readable'));

    summaryUnreadable(end+1,1) = ...
        sum(idx & strcmp(qualityTable.Status, 'Unreadable'));

end

summaryTable = table( ...
    summaryClasses, summaryTotal, ...
    summaryReadable, summaryUnreadable, ...
    'VariableNames', ...
    {'Class','TotalImages','Readable','Unreadable'});

disp(summaryTable);

writetable(summaryTable, ...
    fullfile(tablesPath, 'image_quality_summary.csv'));

fprintf('\nQuality verification completed.\n');
fprintf('Reports saved in results/tables.\n');
