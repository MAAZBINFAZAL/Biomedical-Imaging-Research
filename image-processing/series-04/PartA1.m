%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Intensity Transformations and Histograms - Part A1
% Filename: Maaz_LE4_PartA1.m
% Author: Maaz Bin Fazal
% Instructor: Dr. Rhodes
% Course: EGR 432/532 Biomedical Imaging and Image Processing
%
% Description:
% This script applies two piecewise-linear contrast transformations
% to Pollen.tif. The first transformation stretches the original
% intensity range to the full grayscale range. The second transformation
% uses the mean image intensity as the transition point.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

%% Display Program Information

fprintf('====================================================\n');
fprintf('LE4 PART A1 - CONTRAST STRETCHING\n');
fprintf('====================================================\n');

%% Load Pollen Image

fprintf('Loading Pollen.tif...\n');

pollenImage = imread('Pollen.tif');

fprintf('Image loaded successfully.\n');

% Convert image to double precision for calculations.
pollenDouble = double(pollenImage);

% Determine image dimensions.
[rows, columns] = size(pollenDouble);

fprintf('Original image size: %d rows x %d columns\n', ...
    rows, columns);

%% Determine Intensity Information

L = 256;

rMin = min(pollenDouble(:));
rMax = max(pollenDouble(:));
meanIntensity = mean(pollenDouble(:));

fprintf('Original intensity range: %.0f to %.0f\n', ...
    rMin, rMax);

fprintf('Mean image intensity: %.4f\n', meanIntensity);

%% Transformation 1 - Full Contrast Stretching

% Required control points:
%
% (r1,s1) = (rMin,0)
% (r2,s2) = (rMax,L-1)
%
% Stretch the actual image intensity range to 0 through 255.

contrastStretch1 = ...
    (pollenDouble - rMin) .* ((L - 1) / (rMax - rMin));

% Keep values inside the valid grayscale range.
contrastStretch1(contrastStretch1 < 0) = 0;
contrastStretch1(contrastStretch1 > (L - 1)) = L - 1;

fprintf('Transformation 1 completed.\n');

%% Transformation 2 - Mean-Based Transformation

% Required control points:
%
% (r1,s1) = (m,0)
% (r2,s2) = (m,L-1)
%
% where m is the mean image intensity.
%
% Intensities below the mean are mapped to 0.
% Intensities at or above the mean are mapped to 255.

contrastStretch2 = zeros(size(pollenDouble));

contrastStretch2(pollenDouble >= meanIntensity) = L - 1;

fprintf('Transformation 2 completed.\n');

%% Display Results

figure('Color', 'w', ...
    'Position', [50 150 1600 500]);

tiledlayout(1,3, ...
    'TileSpacing', 'compact', ...
    'Padding', 'compact');

% Original Pollen Image
nexttile;

image(pollenDouble);
formatImagePlot('Original Pollen Image', ...
    'Pixel Column', 'Pixel Row');

% Transformation 1
nexttile;

imagesc(contrastStretch1);
formatImagePlot('Contrast Stretch: r_{min} to r_{max}', ...
    'Pixel Column', 'Pixel Row');

% Transformation 2
nexttile;

imagesc(contrastStretch2);
formatImagePlot('Mean-Based Transformation', ...
    'Pixel Column', 'Pixel Row');

sgtitle('Part A1: Pollen Image - Contrast Stretching', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

%% Save Figure

figureName = 'Maaz_LE4_Figure1_Contrast_Stretching.png';

exportgraphics(gcf, figureName, ...
    'Resolution', 300);

%% Display Results in Command Window

fprintf('\n---------------- RESULTS ----------------\n');

fprintf('Image size: %d rows x %d columns\n', ...
    rows, columns);

fprintf('Original intensity range: %.4f to %.4f\n', ...
    rMin, rMax);

fprintf('Mean image intensity: %.4f\n', ...
    meanIntensity);

fprintf('\nTransformation 1:\n');
fprintf('(r1,s1) = (%.4f, 0)\n', rMin);
fprintf('(r2,s2) = (%.4f, %d)\n', rMax, L - 1);

fprintf('Output intensity range: %.4f to %.4f\n', ...
    min(contrastStretch1(:)), ...
    max(contrastStretch1(:)));

fprintf('\nTransformation 2:\n');
fprintf('Mean intensity m = %.4f\n', meanIntensity);
fprintf('(r1,s1) = (%.4f, 0)\n', meanIntensity);
fprintf('(r2,s2) = (%.4f, %d)\n', ...
    meanIntensity, L - 1);

fprintf('Output intensity range: %.4f to %.4f\n', ...
    min(contrastStretch2(:)), ...
    max(contrastStretch2(:)));

fprintf('\nFigure saved as:\n');
fprintf('%s\n', figureName);

fprintf('\nPART A1 COMPLETED SUCCESSFULLY\n');
fprintf('====================================================\n');