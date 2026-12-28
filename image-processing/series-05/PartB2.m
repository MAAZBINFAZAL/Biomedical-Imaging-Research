%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Spatial Filtering and Image Enhancement - Part B2
% Filename: Maaz_LE5_PartB2.m
%
% Description:
% This script applies the two Sobel masks specified in the assignment
% to ContactLens.tif. The directional gradient components gx and gy
% are calculated, followed by the approximate gradient magnitude
% M(x,y) = abs(gx) + abs(gy).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

%% Load Contact Lens Image

contactLens = imread('ContactLens.tif');

contactDouble = double(contactLens);

[rows, columns] = size(contactDouble);

%% Sobel Masks

% Left mask from assignment -> gx
sobelGx = [ ...
    -1 -2 -1;
     0  0  0;
     1  2  1];

% Right mask from assignment -> gy
sobelGy = [ ...
    -1  0  1;
    -2  0  2;
    -1  0  1];

%% Calculate gx and gy

% filter2 performs the required neighborhood operation using
% the Sobel coefficients shown in the assignment.

gx = filter2( ...
    sobelGx, ...
    contactDouble, ...
    'same');

gy = filter2( ...
    sobelGy, ...
    contactDouble, ...
    'same');

%% Approximate Gradient Magnitude

% Assignment approximation:
%
% M(x,y) = abs(gx) + abs(gy)

gradientMagnitude = ...
    abs(gx) + abs(gy);

%% Display Results

figure('Color', 'w', ...
    'Position', [40 50 1600 900]);

tiledlayout(2,2, ...
    'TileSpacing', 'loose', ...
    'Padding', 'compact');

%% Original Image

nexttile;

imagesc(contactDouble);

formatImagePlot( ...
    'Original Contact Lens Image', ...
    'Pixel Column', ...
    'Pixel Row');

%% gx

nexttile;

imagesc(gx);

formatImagePlot( ...
    'Sobel Gradient Component g_x', ...
    'Pixel Column', ...
    'Pixel Row');

%% gy

nexttile;

imagesc(gy);

formatImagePlot( ...
    'Sobel Gradient Component g_y', ...
    'Pixel Column', ...
    'Pixel Row');

%% Gradient Magnitude

nexttile;

imagesc(gradientMagnitude);

formatImagePlot( ...
    'Gradient Magnitude: |g_x| + |g_y|', ...
    'Pixel Column', ...
    'Pixel Row');

%% Overall Figure Title

sgtitle( ...
    'Part B2: Contact Lens - Sobel Gradient Filtering', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

%% Save Figure

figureName = ...
    'Maaz_LE5_Figure4_ContactLens_Sobel_Gradient.png';

exportgraphics(gcf, ...
    figureName, ...
    'Resolution', 300);

%% Compact Command Window Results

fprintf('LE5 PART B2 - SOBEL GRADIENT FILTER\n\n');

fprintf('Image size: %d x %d\n\n', ...
    rows, columns);

fprintf('Sobel mask for gx:\n');
disp(sobelGx);

fprintf('Sobel mask for gy:\n');
disp(sobelGy);

fprintf('gx range: %.2f to %.2f\n', ...
    min(gx(:)), max(gx(:)));

fprintf('gy range: %.2f to %.2f\n', ...
    min(gy(:)), max(gy(:)));

fprintf('Gradient magnitude range: %.2f to %.2f\n', ...
    min(gradientMagnitude(:)), ...
    max(gradientMagnitude(:)));