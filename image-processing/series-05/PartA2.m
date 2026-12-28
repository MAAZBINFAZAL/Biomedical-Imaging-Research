%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Spatial Filtering and Image Enhancement - Part A2
% Filename: Maaz_LE5_PartA2.m
%
% Description:
% This script compares a 3 x 3 linear averaging filter with a
% 3 x 3 nonlinear median filter using CircuitBoard.tif.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

%% Load Circuit Board Image

circuitImage = imread('CircuitBoard.tif');

circuitDouble = double(circuitImage);

[rows, columns] = size(circuitDouble);

%% 3 x 3 Averaging Filter

averageMask = ones(3,3) / 9;

averageImage = conv2( ...
    circuitDouble, ...
    averageMask, ...
    'same');

%% 3 x 3 Median Filter

medianImage = medfilt2( ...
    circuitImage, ...
    [3 3], ...
    'zeros');

%% Display Results

figure('Color', 'w', ...
    'Position', [50 150 1600 500]);

tiledlayout(1,3, ...
    'TileSpacing', 'compact', ...
    'Padding', 'compact');

% Original Image
nexttile;

imagesc(circuitDouble);

formatImagePlot( ...
    'Original Circuit Board', ...
    'Pixel Column', ...
    'Pixel Row');

% Averaging Filter
nexttile;

imagesc(averageImage);

formatImagePlot( ...
    '3 x 3 Averaging Filter', ...
    'Pixel Column', ...
    'Pixel Row');

% Median Filter
nexttile;

imagesc(medianImage);

formatImagePlot( ...
    '3 x 3 Median Filter', ...
    'Pixel Column', ...
    'Pixel Row');

sgtitle( ...
    'Part A2: Circuit Board - Average vs Median Filtering', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

%% Save Figure

figureName = ...
    'Maaz_LE5_Figure2_CircuitBoard_Average_Median.png';

exportgraphics(gcf, ...
    figureName, ...
    'Resolution', 300);

%% Compact Command Window Results

fprintf('LE5 PART A2 - AVERAGE VS MEDIAN FILTER\n\n');

fprintf('Image size: %d x %d\n', ...
    rows, columns);

fprintf('Average filter: 3 x 3\n');
fprintf('Median filter: 3 x 3\n');

fprintf('Original range: %.0f to %.0f\n', ...
    min(circuitDouble(:)), ...
    max(circuitDouble(:)));

fprintf('Average-filter range: %.2f to %.2f\n', ...
    min(averageImage(:)), ...
    max(averageImage(:)));

fprintf('Median-filter range: %d to %d\n', ...
    min(medianImage(:)), ...
    max(medianImage(:)));