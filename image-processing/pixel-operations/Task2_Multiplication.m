%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Dental Image Multiplication
% Filename: LE1_Task2_Multiplication.m
% Description: Use a binary mask to retain selected dental regions.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
clc;
close all;

% Define display limits and the white value in the supplied mask.
intensityLimits = [0 255];
maskWhiteValue = 255;

% Load the original image and mask.
dentalImage = double(imread('Dental_Image.tif'));
originalMask = imread('Dental_Mask.tif');

assert(isequal(size(dentalImage), size(originalMask)), ...
    'The dental image and mask must have the same dimensions.');

% Retain white rectangles and exclude the stray gray bottom-edge line.
binaryMask = double(originalMask == maskWhiteValue);

% Multiply corresponding pixels.
maskedImage = dentalImage .* binaryMask;

% Display originals, binary mask, and result.
figure('Color', 'w', 'Position', [100 100 1100 800]);

subplot(2, 2, 1);
imagesc(dentalImage, intensityLimits);
formatImagePlot('Original Dental Image');

subplot(2, 2, 2);
imagesc(originalMask, intensityLimits);
formatImagePlot('Original Supplied Mask');

subplot(2, 2, 3);
imagesc(binaryMask, [0 1]);
formatImagePlot('Binary Mask');

subplot(2, 2, 4);
imagesc(maskedImage, intensityLimits);
formatImagePlot('Dental Image Multiplied by Mask');

% Print image dimensions and the number of retained pixels.
fprintf('Image dimensions: %d rows x %d columns\n', ...
    size(dentalImage, 1), size(dentalImage, 2));

fprintf('Pixels retained by mask: %d\n', nnz(binaryMask));