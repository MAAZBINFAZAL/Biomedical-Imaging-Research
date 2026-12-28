%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Intensity Transformations and Histograms - Part A2
% Filename: Maaz_LE4_PartA2.m
% Description:
% This script performs intensity-level slicing on KidneyAngio.tif.
% Case A creates a binary image for intensities between A = 100
% and B = 200. Case B sets intensities between A and B to black
% while leaving all other intensity values unchanged.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

%% Program Header

fprintf('====================================================\n');
fprintf('LE4 PART A2 - INTENSITY LEVEL SLICING\n');
fprintf('====================================================\n');

%% Load Kidney Angiogram

fprintf('Loading KidneyAngio.tif...\n');

kidneyImage = imread('KidneyAngio.tif');

fprintf('Image loaded successfully.\n');

kidneyDouble = double(kidneyImage);

[rows, columns] = size(kidneyDouble);

fprintf('Original image size: %d rows x %d columns\n', ...
    rows, columns);

fprintf('Original intensity range: %.0f to %.0f\n', ...
    min(kidneyDouble(:)), max(kidneyDouble(:)));

%% Define Intensity Range

A = 100;
B = 200;
L = 256;

fprintf('Intensity slicing range: A = %d, B = %d\n', A, B);

%% Case A - Binary Intensity-Level Slicing

% Pixels with intensities between A and B are assigned white.
% All other pixels are assigned black.

binarySlice = zeros(size(kidneyDouble));

binarySlice(kidneyDouble >= A & kidneyDouble <= B) = L - 1;

fprintf('Binary intensity-level slicing completed.\n');

%% Case B - Set Selected Range to Black

% Intensities between A and B are set to black.
% All other intensity values remain unchanged.

rangeBlack = kidneyDouble;

rangeBlack(kidneyDouble >= A & kidneyDouble <= B) = 0;

fprintf('Range-suppression intensity slicing completed.\n');

%% Display Results

figure('Color', 'w', ...
    'Position', [50 150 1600 500]);

tiledlayout(1,3, ...
    'TileSpacing', 'compact', ...
    'Padding', 'compact');

%% Original Image

nexttile;

imagesc(kidneyDouble);

formatImagePlot('Original Kidney Angiogram', ...
    'Pixel Column', 'Pixel Row');

%% Binary Slice

nexttile;

imagesc(binarySlice);

formatImagePlot('Binary Slice: 100 <= r <= 200', ...
    'Pixel Column', 'Pixel Row');

caxis([0 255]);

%% Range Set to Black

nexttile;

imagesc(rangeBlack);

formatImagePlot('100 <= r <= 200 Set to Black', ...
    'Pixel Column', 'Pixel Row');

sgtitle('Part A2: Kidney Angiogram - Intensity-Level Slicing', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

%% Save Figure

figureName = 'Maaz_LE4_Figure2_Intensity_Level_Slicing.png';

exportgraphics(gcf, figureName, ...
    'Resolution', 300);

%% Command Window Results

fprintf('\n---------------- RESULTS ----------------\n');

fprintf('Image size: %d rows x %d columns\n', ...
    rows, columns);

fprintf('Original intensity range: %.4f to %.4f\n', ...
    min(kidneyDouble(:)), max(kidneyDouble(:)));

fprintf('\nIntensity slicing parameters:\n');
fprintf('A = %d\n', A);
fprintf('B = %d\n', B);

fprintf('\nCase A - Binary slice:\n');
fprintf('Pixels inside [%d,%d] -> 255\n', A, B);
fprintf('Pixels outside [%d,%d] -> 0\n', A, B);

uniqueBinaryValues = unique(binarySlice(:));

fprintf('Binary output values:\n');
disp(uniqueBinaryValues');

fprintf('\nCase B - Selected range set to black:\n');
fprintf('Pixels inside [%d,%d] -> 0\n', A, B);
fprintf('Pixels outside [%d,%d] -> unchanged\n', A, B);

fprintf('Case B output intensity range: %.4f to %.4f\n', ...
    min(rangeBlack(:)), max(rangeBlack(:)));

fprintf('\nFigure saved as:\n');
fprintf('%s\n', figureName);

fprintf('\nPART A2 COMPLETED SUCCESSFULLY\n');
fprintf('====================================================\n');