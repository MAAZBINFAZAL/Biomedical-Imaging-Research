%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Image Transformations - Part A1
% Filename: Maaz_LE3_PartA1.m
% Author: Maaz Bin Fazal
% Date: September 30, 2026
% Instructor: Dr. Rhodes
% Course: EGR 432/532 Biomedical Imaging and Image Processing
%
% Description:
% This script applies an image negative transformation to a digital
% mammogram and compares the original, negative, and difference images.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

fprintf('\n====================================================\n');
fprintf('LE3 PART A1 - IMAGE NEGATIVE\n');
fprintf('====================================================\n');

%% Load Digital Mammogram

fprintf('Loading DigitalMammogram.tif...\n');

mammogram = imread('DigitalMammogram.tif');

mammogramDouble = double(mammogram);

fprintf('Image loaded successfully.\n');

%% Image Negative

L = 256;

mammogramNegative = (L - 1) - mammogramDouble;

fprintf('Negative image calculated.\n');

%% Difference Image

differenceImage = mammogramDouble - mammogramNegative;

fprintf('Difference image calculated.\n');

%% Display Results

figure('Color', 'w', ...
    'Position', [50 150 1500 500]);

tiledlayout(1,3, ...
    'TileSpacing', 'compact', ...
    'Padding', 'compact');

% Original Image

nexttile;

imagesc(mammogramDouble);

formatImagePlot('Original Digital Mammogram', ...
    'Pixel Column', 'Pixel Row');

% Negative Image

nexttile;

imagesc(mammogramNegative);

formatImagePlot('Negative Digital Mammogram', ...
    'Pixel Column', 'Pixel Row');

% Difference Image

nexttile;

imagesc(differenceImage);

formatImagePlot('Original - Negative', ...
    'Pixel Column', 'Pixel Row');

sgtitle('Part A1: Digital Mammogram - Image Negative Transformation', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

%% Save Complete Figure

figureName = 'Maaz_LE3_Figure1_Mammogram_Negative.png';

exportgraphics(gcf, figureName, ...
    'Resolution', 300);

%% Display Results in Command Window

fprintf('\n---------------- RESULTS ----------------\n');

fprintf('Image size: %d rows x %d columns\n', ...
    size(mammogram,1), size(mammogram,2));

fprintf('Original intensity range: %.0f to %.0f\n', ...
    min(mammogramDouble(:)), ...
    max(mammogramDouble(:)));

fprintf('Negative intensity range: %.0f to %.0f\n', ...
    min(mammogramNegative(:)), ...
    max(mammogramNegative(:)));

fprintf('Difference intensity range: %.0f to %.0f\n', ...
    min(differenceImage(:)), ...
    max(differenceImage(:)));

fprintf('\nFigure saved as:\n%s\n', figureName);

fprintf('\nPART A1 COMPLETED SUCCESSFULLY\n');
fprintf('====================================================\n');