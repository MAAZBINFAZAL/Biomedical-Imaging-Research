%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Spatial Filtering and Image Enhancement - Part A1
% Filename: Maaz_LE5_PartA1.m
% Author: Maaz Bin Fazal
% Instructor: Dr. Rhodes
% Course: EGR 432/532 Biomedical Imaging and Image Processing
%
% Description:
% This script applies a 15 x 15 linear averaging filter to Hubble.tif.
% The averaged image is then thresholded using a threshold equal to
% 25 percent of the maximum intensity in the averaged image.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

%% Program Header

fprintf('====================================================\n');
fprintf('LE5 PART A1 - SMOOTHING LINEAR FILTER\n');
fprintf('====================================================\n');

%% Load Hubble Image

fprintf('Loading Hubble.tif...\n');

hubbleImage = imread('Hubble.tif');

fprintf('Image loaded successfully.\n');

% Convert to double precision for filtering calculations.
hubbleDouble = double(hubbleImage);

[rows, columns] = size(hubbleDouble);

fprintf('Original image size: %d rows x %d columns\n', ...
    rows, columns);

fprintf('Original intensity range: %.4f to %.4f\n', ...
    min(hubbleDouble(:)), max(hubbleDouble(:)));

%% Create 15 x 15 Averaging Mask

maskSize = 15;

% All coefficients w(s,t) are equal to 1.
averagingMask = ones(maskSize, maskSize);

% Sum of all mask coefficients.
maskCoefficientSum = sum(averagingMask(:));

fprintf('15 x 15 averaging mask created.\n');
fprintf('Number of coefficients: %d\n', maskCoefficientSum);

%% Apply 15 x 15 Averaging Filter

% The filter response is:
%
% g(x,y) =
% sum(sum(w(s,t) * f(x+s,y+t))) / sum(sum(w(s,t)))
%
% conv2(...,'same') keeps the output image the same size as the input.
% Pixels outside the image boundary are treated as zero.

averagedImage = conv2( ...
    hubbleDouble, ...
    averagingMask, ...
    'same') ./ maskCoefficientSum;

fprintf('15 x 15 averaging filter completed.\n');

fprintf('Averaged image intensity range: %.4f to %.4f\n', ...
    min(averagedImage(:)), max(averagedImage(:)));

%% Threshold Calculation

% The assignment specifies:
%
% m = 25 percent of the highest intensity in the averaged image.

maximumAveragedIntensity = max(averagedImage(:));

m = 0.25 * maximumAveragedIntensity;

fprintf('Maximum averaged-image intensity: %.4f\n', ...
    maximumAveragedIntensity);

fprintf('Threshold m = 25%% of maximum = %.4f\n', m);

%% Apply Thresholding

% Use the same binary thresholding concept used in LE4:
%
% intensity < m  -> 0
% intensity >= m -> 255

thresholdedImage = zeros(size(averagedImage));

thresholdedImage(averagedImage >= m) = 255;

fprintf('Thresholding completed.\n');

%% Threshold Statistics

pixelsAboveThreshold = nnz(averagedImage >= m);

totalPixels = numel(averagedImage);

percentAboveThreshold = ...
    100 * pixelsAboveThreshold / totalPixels;

fprintf('Pixels at or above threshold: %d\n', ...
    pixelsAboveThreshold);

fprintf('Percentage at or above threshold: %.2f%%\n', ...
    percentAboveThreshold);

%% Display Results

figure('Color', 'w', ...
    'Position', [50 150 1600 500]);

tiledlayout(1,3, ...
    'TileSpacing', 'compact', ...
    'Padding', 'compact');

%% Original Image

nexttile;

imagesc(hubbleDouble);

formatImagePlot( ...
    'Original Hubble Image', ...
    'Pixel Column', ...
    'Pixel Row');

%% Averaged Image

nexttile;

imagesc(averagedImage);

formatImagePlot( ...
    '15 x 15 Averaged Image', ...
    'Pixel Column', ...
    'Pixel Row');

%% Thresholded Image

nexttile;

imagesc(thresholdedImage);

formatImagePlot( ...
    sprintf('Thresholded Image: m = %.2f', m), ...
    'Pixel Column', ...
    'Pixel Row');

caxis([0 255]);

%% Overall Figure Title

sgtitle( ...
    'Part A1: Hubble Image - 15 x 15 Averaging and Thresholding', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

%% Save Figure

figureName = ...
    'Maaz_LE5_Figure1_Hubble_Averaging_Thresholding.png';

exportgraphics(gcf, ...
    figureName, ...
    'Resolution', 300);

%% Command Window Results

fprintf('\n---------------- RESULTS ----------------\n');

fprintf('Image size: %d rows x %d columns\n', ...
    rows, columns);

fprintf('Original intensity range: %.4f to %.4f\n', ...
    min(hubbleDouble(:)), ...
    max(hubbleDouble(:)));

fprintf('\nAveraging filter:\n');
fprintf('Mask size: %d x %d\n', ...
    maskSize, maskSize);
fprintf('Mask coefficient value: 1\n');
fprintf('Sum of mask coefficients: %.0f\n', ...
    maskCoefficientSum);

fprintf('\nAveraged image:\n');
fprintf('Intensity range: %.4f to %.4f\n', ...
    min(averagedImage(:)), ...
    max(averagedImage(:)));

fprintf('\nThresholding:\n');
fprintf('Maximum averaged intensity: %.4f\n', ...
    maximumAveragedIntensity);
fprintf('Threshold percentage: 25%%\n');
fprintf('Threshold m: %.4f\n', m);
fprintf('Binary output values: 0 and 255\n');

fprintf('Pixels at or above threshold: %d\n', ...
    pixelsAboveThreshold);

fprintf('Percentage at or above threshold: %.2f%%\n', ...
    percentAboveThreshold);

fprintf('\nFigure saved as:\n');
fprintf('%s\n', figureName);

fprintf('\nPART A1 COMPLETED SUCCESSFULLY\n');
fprintf('====================================================\n');