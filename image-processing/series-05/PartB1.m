%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Spatial Filtering and Image Enhancement - Part B1
% Filename: Maaz_LE5_PartB1.m
%
% Description:
% This script applies two Laplacian spatial filters to Moon.tif.
% The first mask ignores diagonal neighbors, while the second includes
% diagonal neighbors. Each Laplacian is scaled to 0-255 and used to
% sharpen the original image with c = -1.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

%% Load Moon Image

moonImage = imread('Moon.tif');
moonDouble = double(moonImage);

[rows, columns] = size(moonDouble);

%% Laplacian Masks

% Mask 1: diagonal neighbors ignored
laplacianMask1 = [ ...
     0  1  0;
     1 -4  1;
     0  1  0];

% Mask 2: diagonal neighbors included
laplacianMask2 = [ ...
     1  1  1;
     1 -8  1;
     1  1  1];

%% Mask 1 - Laplacian

laplacian1 = conv2( ...
    moonDouble, ...
    laplacianMask1, ...
    'same');

% Scale Laplacian to 0-255.
% Shift the minimum value to zero, then normalize.

laplacian1Shifted = ...
    laplacian1 - min(laplacian1(:));

laplacian1Scaled = ...
    255 * laplacian1Shifted / max(laplacian1Shifted(:));

%% Mask 1 - Sharpened Image

c = -1;

sharpened1 = ...
    moonDouble + c * laplacian1;

% Scale sharpened image to 0-255.

sharpened1Scaled = ...
    255 * (sharpened1 - min(sharpened1(:))) / ...
    (max(sharpened1(:)) - min(sharpened1(:)));

%% Mask 2 - Laplacian

laplacian2 = conv2( ...
    moonDouble, ...
    laplacianMask2, ...
    'same');

laplacian2Shifted = ...
    laplacian2 - min(laplacian2(:));

laplacian2Scaled = ...
    255 * laplacian2Shifted / max(laplacian2Shifted(:));

%% Mask 2 - Sharpened Image

sharpened2 = ...
    moonDouble + c * laplacian2;

sharpened2Scaled = ...
    255 * (sharpened2 - min(sharpened2(:))) / ...
    (max(sharpened2(:)) - min(sharpened2(:)));

%% Display Results

figure('Color', 'w', ...
    'Position', [40 40 1600 650]);

tiledlayout(2,4, ...
    'TileSpacing', 'loose', ...
    'Padding', 'compact');

% Original
nexttile;

imagesc(moonDouble);

formatImagePlot( ...
    'Original Moon Image', ...
    'Pixel Column', ...
    'Pixel Row');

% Raw Laplacian - Mask 1
nexttile;

imagesc(laplacian1);

formatImagePlot( ...
    'Laplacian: 4-Neighbor Mask', ...
    'Pixel Column', ...
    'Pixel Row');

% Scaled Laplacian - Mask 1
nexttile;

imagesc(laplacian1Scaled);

formatImagePlot( ...
    'Scaled Laplacian: 4-Neighbor', ...
    'Pixel Column', ...
    'Pixel Row');

caxis([0 255]);

% Sharpened - Mask 1
nexttile;

imagesc(sharpened1Scaled);

formatImagePlot( ...
    'Sharpened: 4-Neighbor Mask', ...
    'Pixel Column', ...
    'Pixel Row');

caxis([0 255]);

% Raw Laplacian - Mask 2
nexttile;

imagesc(laplacian2);

formatImagePlot( ...
    'Laplacian: 8-Neighbor Mask', ...
    'Pixel Column', ...
    'Pixel Row');

% Scaled Laplacian - Mask 2
nexttile;

imagesc(laplacian2Scaled);

formatImagePlot( ...
    'Scaled Laplacian: 8-Neighbor', ...
    'Pixel Column', ...
    'Pixel Row');

caxis([0 255]);

% Sharpened - Mask 2
nexttile;

imagesc(sharpened2Scaled);

formatImagePlot( ...
    'Sharpened: 8-Neighbor Mask', ...
    'Pixel Column', ...
    'Pixel Row');

caxis([0 255]);

% Empty tile
nexttile;
axis off;

sgtitle( ...
    'Part B1: Moon Image  Laplacian Sharpening', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

%% Save Figure

figureName = ...
    'Maaz_LE5_Figure3_Moon_Laplacian_Sharpening.png';

exportgraphics(gcf, ...
    figureName, ...
    'Resolution', 300);

%% Compact Command Window Results

fprintf('LE5 PART B1 - LAPLACIAN SHARPENING\n\n');

fprintf('Image size: %d x %d\n\n', ...
    rows, columns);

fprintf('Mask 1 - 4-neighbor Laplacian:\n');
disp(laplacianMask1);

fprintf('Raw Laplacian range: %.2f to %.2f\n', ...
    min(laplacian1(:)), ...
    max(laplacian1(:)));

fprintf('Sharpened range after scaling: %.0f to %.0f\n\n', ...
    min(sharpened1Scaled(:)), ...
    max(sharpened1Scaled(:)));

fprintf('Mask 2 - 8-neighbor Laplacian:\n');
disp(laplacianMask2);

fprintf('Raw Laplacian range: %.2f to %.2f\n', ...
    min(laplacian2(:)), ...
    max(laplacian2(:)));

fprintf('Sharpened range after scaling: %.0f to %.0f\n', ...
    min(sharpened2Scaled(:)), ...
    max(sharpened2Scaled(:)));

fprintf('\nc = %.0f\n', c);