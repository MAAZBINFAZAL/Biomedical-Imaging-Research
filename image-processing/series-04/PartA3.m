%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Intensity Transformations and Histograms - Part A3
% Filename: Maaz_LE4_PartA3.m
%
% Description:
% This script performs bit-plane slicing on Dollars.tif. The eight
% individual bit planes are displayed, the image is reconstructed
% using selected higher-order planes, and difference images are
% calculated to evaluate reconstruction quality.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

%% Program Header

fprintf('====================================================\n');
fprintf('LE4 PART A3 - BIT-PLANE SLICING\n');
fprintf('====================================================\n');

%% Load Dollars Image

fprintf('Loading Dollars.tif...\n');

dollarsImage = imread('Dollars.tif');

fprintf('Image loaded successfully.\n');

% Convert to grayscale if needed.
if ndims(dollarsImage) == 3
    dollarsImage = rgb2gray(dollarsImage);
end

% Ensure 8-bit representation.
dollarsImage = uint8(dollarsImage);

[rows, columns] = size(dollarsImage);

fprintf('Original image size: %d rows x %d columns\n', ...
    rows, columns);

fprintf('Original intensity range: %d to %d\n', ...
    min(dollarsImage(:)), max(dollarsImage(:)));

%% Extract Eight Bit Planes

bitPlanes = cell(1,8);

for bitNumber = 1:8

    bitPlanes{bitNumber} = bitget(dollarsImage, bitNumber);

    fprintf('Bit plane %d extracted.\n', bitNumber);

end

%% Reconstruct Image Using Selected Bit Planes

% Reconstruction A: planes 7 and 8
reconstruction78 = ...
    uint16(bitPlanes{7}) * 64 + ...
    uint16(bitPlanes{8}) * 128;

% Reconstruction B: planes 6, 7, and 8
reconstruction678 = ...
    uint16(bitPlanes{6}) * 32 + ...
    uint16(bitPlanes{7}) * 64 + ...
    uint16(bitPlanes{8}) * 128;

% Reconstruction C: planes 5, 6, 7, and 8
reconstruction5678 = ...
    uint16(bitPlanes{5}) * 16 + ...
    uint16(bitPlanes{6}) * 32 + ...
    uint16(bitPlanes{7}) * 64 + ...
    uint16(bitPlanes{8}) * 128;

fprintf('Image reconstructions completed.\n');

%% Difference Images

originalDouble = double(dollarsImage);

difference78 = ...
    originalDouble - double(reconstruction78);

difference678 = ...
    originalDouble - double(reconstruction678);

difference5678 = ...
    originalDouble - double(reconstruction5678);

fprintf('Difference images calculated.\n');

%% Figure 3 - Original and Eight Bit Planes

figure('Color', 'w', ...
    'Position', [40 40 1500 900]);

tiledlayout(3,3, ...
    'TileSpacing', 'compact', ...
    'Padding', 'compact');

%% Original Image

nexttile;

imagesc(dollarsImage);

formatImagePlot('Original Dollars Image', ...
    'Pixel Column', 'Pixel Row');

caxis([0 255]);

%% Bit Planes

for bitNumber = 1:8

    nexttile;

    imagesc(bitPlanes{bitNumber});

    formatImagePlot( ...
        sprintf('Bit Plane %d', bitNumber), ...
        'Pixel Column', 'Pixel Row');

    caxis([0 1]);

end

sgtitle('Part A3: Dollars Image - Eight Bit Planes', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

figureName1 = 'Maaz_LE4_Figure3_Bit_Planes.png';

exportgraphics(gcf, figureName1, ...
    'Resolution', 300);

%% Figure 4 - Reconstructions and Difference Images

figure('Color', 'w', ...
    'Position', [40 40 1500 900]);

tiledlayout(2,4, ...
    'TileSpacing', 'compact', ...
    'Padding', 'compact');

%% Original

nexttile;

imagesc(dollarsImage);

formatImagePlot('Original Dollars Image', ...
    'Pixel Column', 'Pixel Row');

caxis([0 255]);

%% Reconstruction Using Planes 7 and 8

nexttile;

imagesc(reconstruction78);

formatImagePlot('Reconstruction: Planes 7-8', ...
    'Pixel Column', 'Pixel Row');

caxis([0 255]);

%% Reconstruction Using Planes 6 through 8

nexttile;

imagesc(reconstruction678);

formatImagePlot('Reconstruction: Planes 6-8', ...
    'Pixel Column', 'Pixel Row');

caxis([0 255]);

%% Reconstruction Using Planes 5 through 8

nexttile;

imagesc(reconstruction5678);

formatImagePlot('Reconstruction: Planes 5-8', ...
    'Pixel Column', 'Pixel Row');

caxis([0 255]);

%% Difference for Planes 7-8

nexttile;

imagesc(difference78);

formatImagePlot('Difference: Original - Planes 7-8', ...
    'Pixel Column', 'Pixel Row');

%% Difference for Planes 6-8

nexttile;

imagesc(difference678);

formatImagePlot('Difference: Original - Planes 6-8', ...
    'Pixel Column', 'Pixel Row');

%% Difference for Planes 5-8

nexttile;

imagesc(difference5678);

formatImagePlot('Difference: Original - Planes 5-8', ...
    'Pixel Column', 'Pixel Row');

%% Empty Final Tile

nexttile;
axis off;

sgtitle('Part A3: Dollars Image - Reconstruction and Difference Images', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

figureName2 = 'Maaz_LE4_Figure4_Reconstruction_Differences.png';

exportgraphics(gcf, figureName2, ...
    'Resolution', 300);

%% Command Window Results

fprintf('\n---------------- RESULTS ----------------\n');

fprintf('Image size: %d rows x %d columns\n', ...
    rows, columns);

fprintf('Original intensity range: %d to %d\n', ...
    min(dollarsImage(:)), max(dollarsImage(:)));

fprintf('\nBit planes extracted: 1 through 8\n');

fprintf('\nReconstruction A:\n');
fprintf('Planes used: 7 and 8\n');
fprintf('Weights: 64 and 128\n');
fprintf('Intensity range: %d to %d\n', ...
    min(reconstruction78(:)), max(reconstruction78(:)));

fprintf('\nReconstruction B:\n');
fprintf('Planes used: 6, 7, and 8\n');
fprintf('Weights: 32, 64, and 128\n');
fprintf('Intensity range: %d to %d\n', ...
    min(reconstruction678(:)), max(reconstruction678(:)));

fprintf('\nReconstruction C:\n');
fprintf('Planes used: 5, 6, 7, and 8\n');
fprintf('Weights: 16, 32, 64, and 128\n');
fprintf('Intensity range: %d to %d\n', ...
    min(reconstruction5678(:)), max(reconstruction5678(:)));

fprintf('\nDifference image ranges:\n');

fprintf('Original - Planes 7-8: %.0f to %.0f\n', ...
    min(difference78(:)), max(difference78(:)));

fprintf('Original - Planes 6-8: %.0f to %.0f\n', ...
    min(difference678(:)), max(difference678(:)));

fprintf('Original - Planes 5-8: %.0f to %.0f\n', ...
    min(difference5678(:)), max(difference5678(:)));

%% Mean Absolute Difference

mad78 = mean(abs(difference78(:)));
mad678 = mean(abs(difference678(:)));
mad5678 = mean(abs(difference5678(:)));

fprintf('\nMean absolute difference:\n');
fprintf('Planes 7-8 reconstruction: %.4f\n', mad78);
fprintf('Planes 6-8 reconstruction: %.4f\n', mad678);
fprintf('Planes 5-8 reconstruction: %.4f\n', mad5678);

fprintf('\nFigures saved as:\n');
fprintf('%s\n', figureName1);
fprintf('%s\n', figureName2);

fprintf('\nPART A3 COMPLETED SUCCESSFULLY\n');
fprintf('====================================================\n');