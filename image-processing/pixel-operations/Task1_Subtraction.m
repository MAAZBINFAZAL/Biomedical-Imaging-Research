%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Image Subtraction
% Filename: LE1_Task1_Subtraction.m
% Author: Maaz Bin Fazal
% Date: Enter submission date
% Instructor: Dr. Samhita Rhodes
% Description: Display original angiogram images and their signed difference.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
clc;
close all;

% Define display limits for the original images.
originalLimits = [0 255];

% Load images as double to preserve negative subtraction values.
liveImage = double(imread('Angio_Live.tif'));
maskImage = double(imread('Angio_Mask.tif'));

assert(isequal(size(liveImage), size(maskImage)), ...
    'The live image and mask must have the same dimensions.');

% Subtract the pre-contrast mask from the live image.
differenceImage = liveImage - maskImage;

% Use a symmetric intensity scale for the difference image.
differenceLimit = max(abs(differenceImage(:)));
differenceLimit = max(differenceLimit, 1);

% Display both originals and the subtraction result.
figure('Color', 'w', 'Position', [100 100 1200 450]);

subplot(1, 3, 1);
imagesc(maskImage, originalLimits);
axis image;
colormap(gca, gray(256));
colorbar;
title('Original Pre-contrast Mask');
xlabel('Column (pixels)');
ylabel('Row (pixels)');
grid on;

subplot(1, 3, 2);
imagesc(liveImage, originalLimits);
axis image;
colormap(gca, gray(256));
colorbar;
title('Original Live Angiogram');
xlabel('Column (pixels)');
ylabel('Row (pixels)');
grid on;

subplot(1, 3, 3);
imagesc(differenceImage, [-differenceLimit differenceLimit]);
axis image;
colormap(gca, gray(256));
colorbar;
title('Difference: Live Minus Mask');
xlabel('Column (pixels)');
ylabel('Row (pixels)');
grid on;

% Print image dimensions and the difference range.
fprintf('Image dimensions: %d rows x %d columns\n', ...
    size(liveImage, 1), size(liveImage, 2));

fprintf('Minimum difference: %.0f\n', min(differenceImage(:)));
fprintf('Maximum difference: %.0f\n', max(differenceImage(:)));
% Improve readability of axes, titles, and colorbars.
allAxes = findall(gcf, 'Type', 'axes');

for k = 1:numel(allAxes)
    allAxes(k).XColor = 'k';
    allAxes(k).YColor = 'k';
    allAxes(k).Title.Color = 'k';
    allAxes(k).XLabel.Color = 'k';
    allAxes(k).YLabel.Color = 'k';
end

allColorbars = findall(gcf, 'Type', 'colorbar');
set(allColorbars, 'Color', 'k');         