%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Image Interpolation
% Filename: LE1_Task6_Interpolation.m
% Description: Enlarge the reduced chronometer using three methods.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
clc;
close all;

% Define output resolution, display limits, and close up location.
targetDpi = 900;
intensityLimits = [0 255];
detailColumns = [0.38 0.62];
detailRows = [0.31 0.44];

% Load the original image and the reduced image saved in Task 5.
originalImage = imread('Chronometer.tif');
reducedImage = imread('Chronometer_300dpi.tif');
savedData = load('Chronometer_300dpi.mat', 'sourceDpi');
sourceDpi = savedData.sourceDpi;

% Use the actual source resolution: 900/312.5 = 2.88.
scaleFactor = targetDpi / sourceDpi;

% Enlarge the same input using three interpolation methods.
nearestImage = imresize(reducedImage, scaleFactor, 'nearest');
bilinearImage = imresize(reducedImage, scaleFactor, 'bilinear');
bicubicImage = imresize(reducedImage, scaleFactor, 'bicubic');

% Display the originals and all interpolation results.
comparisonImages = {originalImage, reducedImage, ...
    nearestImage, bilinearImage, bicubicImage};

comparisonTitles = {'Original: 1250 dpi', ...
    sprintf('Reduced input: %g dpi', sourceDpi), ...
    'Nearest Neighbor: 900 dpi', ...
    'Bilinear: 900 dpi', ...
    'Bicubic: 900 dpi'};

figure('Color', 'w', 'Position', [50 50 1200 850]);

for index = 1:numel(comparisonImages)

    currentImage = comparisonImages{index};

    subplot(2, 3, index);
    imagesc(currentImage, intensityLimits);
    formatImagePlot(comparisonTitles{index});

    xticks(round(linspace(1, size(currentImage, 2), 4)));
end

% Compare matching close-ups to reveal differences in edge quality.
detailImages = {originalImage, nearestImage, ...
    bilinearImage, bicubicImage};

detailTitles = {'Original Detail', 'Nearest Neighbor Detail', ...
    'Bilinear Detail', 'Bicubic Detail'};

figure('Color', 'w', 'Position', [100 100 1100 750]);

for index = 1:numel(detailImages)

    currentImage = detailImages{index};
    [numberRows, numberColumns] = size(currentImage);

    subplot(2, 2, index);
    imagesc(currentImage, intensityLimits);
    formatImagePlot(detailTitles{index});

    % Show approximately the same region of the dial in each image.
    columnLimits = round(1 + detailColumns * (numberColumns - 1));
    rowLimits = round(1 + detailRows * (numberRows - 1));

    xlim(columnLimits);
    ylim(rowLimits);
    xticks(round(linspace(columnLimits(1), columnLimits(2), 4)));
end

% Save the interpolated images with their output resolution.
imwrite(nearestImage, 'Chronometer_900dpi_Nearest.tif', ...
    'Resolution', targetDpi);

imwrite(bilinearImage, 'Chronometer_900dpi_Bilinear.tif', ...
    'Resolution', targetDpi);

imwrite(bicubicImage, 'Chronometer_900dpi_Bicubic.tif', ...
    'Resolution', targetDpi);

% Print sampling information and output dimensions.
fprintf('Source resolution: %.1f dpi\n', sourceDpi);
fprintf('Target resolution: %.1f dpi\n', targetDpi);
fprintf('Enlargement factor: %.2f\n', scaleFactor);

fprintf('Input dimensions: %d rows x %d columns\n', ...
    size(reducedImage, 1), size(reducedImage, 2));

fprintf('Output dimensions: %d rows x %d columns\n', ...
    size(nearestImage, 1), size(nearestImage, 2));