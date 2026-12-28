%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Image Transformations - Part A2
% Filename: Maaz_LE3_PartA2.m
% Description:
% This script applies a logarithmic intensity transformation to the
% Fourier transform image and compares the transformed image with
% the original image.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

fprintf('\n====================================================\n');
fprintf('LE3 PART A2 - LOG TRANSFORMATION\n');
fprintf('====================================================\n');

%% Load Fourier Transform Image

fprintf('Loading FourierTransform.tif...\n');

fourierImage = imread('FourierTransform.tif');

fourierDouble = double(fourierImage);

fprintf('Image loaded successfully.\n');

%% Log Transformation

c = 1;

logImage = c * log10(1 + fourierDouble);

fprintf('Base-10 log transformation calculated.\n');

%% Display Results

figure('Color', 'w', ...
    'Position', [100 150 1300 550]);

tiledlayout(1,2, ...
    'TileSpacing', 'compact', ...
    'Padding', 'compact');

% Original Image

nexttile;

imagesc(fourierDouble);

formatImagePlot('Original Fourier Transform', ...
    'Pixel Column', 'Pixel Row');

% Log Transformed Image

nexttile;

imagesc(logImage);

formatImagePlot('Log Transform: c = 1, Base 10', ...
    'Pixel Column', 'Pixel Row');

sgtitle('Part A2: Fourier Transform - Log Intensity Transformation', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

%% Save Complete Figure

figureName = 'Maaz_LE3_Figure2_Log_Transformation.png';

exportgraphics(gcf, figureName, ...
    'Resolution', 300);

%% Display Results in Command Window

fprintf('\n---------------- RESULTS ----------------\n');

fprintf('Image size: %d rows x %d columns\n', ...
    size(fourierImage,1), size(fourierImage,2));

fprintf('Original intensity range: %.4f to %.4f\n', ...
    min(fourierDouble(:)), ...
    max(fourierDouble(:)));

fprintf('Log transformed range: %.4f to %.4f\n', ...
    min(logImage(:)), ...
    max(logImage(:)));

fprintf('Constant c: %.0f\n', c);
fprintf('Logarithm used: base 10\n');

fprintf('\nFigure saved as:\n%s\n', figureName);

fprintf('\nPART A2 COMPLETED SUCCESSFULLY\n');
fprintf('====================================================\n');