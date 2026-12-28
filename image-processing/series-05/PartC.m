%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Spatial Filtering and Image Enhancement - Part C
% Filename: Maaz_LE5_PartC.m
%
% Description:
% This script combines Laplacian sharpening, Sobel gradient filtering,
% averaging, image multiplication, image addition, and gamma correction
% to enhance the skeletal detail in Skeleton.tif.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

%% Load Skeleton Image

skeletonImage = imread('Skeleton.tif');

skeletonDouble = double(skeletonImage);

[rows, columns] = size(skeletonDouble);

%% Step 3 - 8-Neighbor Laplacian

% Use the right Laplacian mask from Part B1.

laplacianMask = [ ...
     1  1  1;
     1 -8  1;
     1  1  1];

laplacianImage = conv2( ...
    skeletonDouble, ...
    laplacianMask, ...
    'same');

% Shift minimum to zero.

laplacianShifted = ...
    laplacianImage - min(laplacianImage(:));

% Scale to 0-255.

laplacianScaled = ...
    255 * laplacianShifted / max(laplacianShifted(:));

%% Step 4 - Add Original and Scaled Laplacian

laplacianAdded = ...
    skeletonDouble + laplacianScaled;

% Scale result to 0-255 for subsequent processing.

laplacianAddedScaled = ...
    255 * (laplacianAdded - min(laplacianAdded(:))) / ...
    (max(laplacianAdded(:)) - min(laplacianAdded(:)));

%% Step 5 - Sobel Gradient

sobelGx = [ ...
    -1 -2 -1;
     0  0  0;
     1  2  1];

sobelGy = [ ...
    -1  0  1;
    -2  0  2;
    -1  0  1];

gx = filter2( ...
    sobelGx, ...
    skeletonDouble, ...
    'same');

gy = filter2( ...
    sobelGy, ...
    skeletonDouble, ...
    'same');

% Approximate Sobel gradient magnitude.

sobelGradient = ...
    abs(gx) + abs(gy);

% Scale Sobel gradient to 0-255.

sobelGradientScaled = ...
    255 * (sobelGradient - min(sobelGradient(:))) / ...
    (max(sobelGradient(:)) - min(sobelGradient(:)));

%% Step 6 - 5 x 5 Averaging Filter

averageMask = ones(5,5) / 25;

smoothedGradient = conv2( ...
    sobelGradientScaled, ...
    averageMask, ...
    'same');

% Scale to 0-255.

smoothedGradientScaled = ...
    255 * (smoothedGradient - min(smoothedGradient(:))) / ...
    (max(smoothedGradient(:)) - min(smoothedGradient(:)));

%% Step 7 - Product Image

% Convert each branch to the range 0-1 before multiplication,
% then return the product to the range 0-255.

laplacianNormalized = ...
    laplacianAddedScaled / 255;

gradientNormalized = ...
    smoothedGradientScaled / 255;

productImage = ...
    laplacianNormalized .* gradientNormalized;

productImageScaled = ...
    255 * productImage;

%% Step 8 - Add Product to Original Image

enhancedImage = ...
    skeletonDouble + productImageScaled;

% Scale enhanced image to 0-255.

enhancedImageScaled = ...
    255 * (enhancedImage - min(enhancedImage(:))) / ...
    (max(enhancedImage(:)) - min(enhancedImage(:)));

%% Step 9 - Gamma Correction

c = 1;
gamma = 0.5;

% Normalize to 0-1 before gamma correction.

enhancedNormalized = ...
    enhancedImageScaled / 255;

gammaCorrected = ...
    c * enhancedNormalized .^ gamma;

gammaCorrectedScaled = ...
    255 * gammaCorrected;

%% Figure 5 - Laplacian and Sobel Stages

figure('Color', 'w', ...
    'Position', [40 50 1600 900]);

tiledlayout(2,2, ...
    'TileSpacing', 'loose', ...
    'Padding', 'compact');

% Original
nexttile;

imshow(skeletonImage);

formatImagePlot( ...
    'Original Skeleton Image', ...
    'Pixel Column', ...
    'Pixel Row');

% Scaled Laplacian
nexttile;

imshow(laplacianScaled, [0 255]);

formatImagePlot( ...
    'Scaled 8-Neighbor Laplacian', ...
    'Pixel Column', ...
    'Pixel Row');

% Original + Laplacian
nexttile;

imshow(laplacianAddedScaled, [0 255]);

formatImagePlot( ...
    'Original + Scaled Laplacian', ...
    'Pixel Column', ...
    'Pixel Row');

% Sobel Gradient
nexttile;

imshow(sobelGradientScaled, [0 255]);

formatImagePlot( ...
    'Scaled Sobel Gradient', ...
    'Pixel Column', ...
    'Pixel Row');

sgtitle( ...
    'Part C: Skeleton Image - Laplacian and Sobel Enhancement', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

figureName1 = ...
    'Maaz_LE5_Figure5_Skeleton_Laplacian_Sobel.png';

exportgraphics(gcf, ...
    figureName1, ...
    'Resolution', 300);

%% Figure 6 - Combined Enhancement

figure('Color', 'w', ...
    'Position', [40 50 1600 900]);

tiledlayout(2,3, ...
    'TileSpacing', 'loose', ...
    'Padding', 'compact');

% Original for comparison
nexttile;

imshow(skeletonImage);

formatImagePlot( ...
    'Original Skeleton Image', ...
    'Pixel Column', ...
    'Pixel Row');

% Smoothed Sobel Gradient
nexttile;

imshow(smoothedGradientScaled, [0 255]);

formatImagePlot( ...
    '5 x 5 Averaged Sobel Gradient', ...
    'Pixel Column', ...
    'Pixel Row');

% Product
nexttile;

imshow(productImageScaled, [0 255]);

formatImagePlot( ...
    'Product Image', ...
    'Pixel Column', ...
    'Pixel Row');

% Original + Product
nexttile;

imshow(enhancedImageScaled, [0 255]);

formatImagePlot( ...
    'Original + Product Image', ...
    'Pixel Column', ...
    'Pixel Row');

% Gamma Corrected
nexttile;

imshow(gammaCorrectedScaled, [0 255]);

formatImagePlot( ...
    'Gamma Corrected: \gamma = 0.5', ...
    'Pixel Column', ...
    'Pixel Row');

% Empty tile
nexttile;
axis off;

sgtitle( ...
    'Part C: Skeleton Image - Combined Spatial Enhancement', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

figureName2 = ...
    'Maaz_LE5_Figure6_Skeleton_Combined_Enhancement.png';

exportgraphics(gcf, ...
    figureName2, ...
    'Resolution', 300);

%% Compact Command Window Results

fprintf('LE5 PART C - COMBINED SPATIAL ENHANCEMENT\n\n');

fprintf('Image size: %d x %d\n', ...
    rows, columns);

fprintf('Laplacian: 8-neighbor mask\n');

fprintf('Sobel gradient range: %.2f to %.2f\n', ...
    min(sobelGradient(:)), ...
    max(sobelGradient(:)));

fprintf('Product range: %.2f to %.2f\n', ...
    min(productImageScaled(:)), ...
    max(productImageScaled(:)));

fprintf('Gamma correction: c = %.0f, gamma = %.1f\n', ...
    c, gamma);

fprintf('Final image range: %.0f to %.0f\n', ...
    min(gammaCorrectedScaled(:)), ...
    max(gammaCorrectedScaled(:)));