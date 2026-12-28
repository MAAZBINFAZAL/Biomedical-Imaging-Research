%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Spatial Filtering and Image Enhancement - Part D
% Filename: Maaz_LE5_PartD.m
%
% Description:
% This script compares global histogram equalization with local
% histogram equalization using a 3 x 3 neighborhood on CheckerBoard.tif.
% For local equalization, only the center pixel of each neighborhood
% is replaced by its locally equalized value.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

%% Load Checker Board Image

checkerImage = imread('CheckerBoard.tif');

checkerImage = uint8(checkerImage);

[rows, columns] = size(checkerImage);

L = 256;

%% Global Histogram Equalization

% Calculate global histogram.
globalHistogram = imhist(checkerImage, L);

% Convert histogram to probability distribution.
globalPDF = globalHistogram / numel(checkerImage);

% Calculate cumulative distribution.
globalCDF = cumsum(globalPDF);

% Histogram equalization transformation.
globalTransformation = round((L - 1) * globalCDF);

% Apply transformation to every pixel.
globalEqualized = uint8( ...
    globalTransformation(double(checkerImage) + 1));

%% Local Histogram Equalization - 3 x 3

% Zero-pad the image so all center pixels can be processed.
paddedImage = padarray( ...
    checkerImage, ...
    [1 1], ...
    0, ...
    'both');

localEqualized = zeros(rows, columns, 'uint8');

%% Process Every Pixel

for row = 1:rows

    for column = 1:columns

        % Extract 3 x 3 neighborhood.
        neighborhood = paddedImage( ...
            row:row+2, ...
            column:column+2);

        % Center pixel intensity.
        centerIntensity = ...
            double(checkerImage(row, column));

        % Calculate histogram of local 3 x 3 neighborhood.
        localHistogram = imhist(neighborhood, L);

        % Local cumulative histogram.
        localCDF = cumsum(localHistogram) / 9;

        % Change only the center pixel.
        localEqualized(row, column) = uint8( ...
            round((L - 1) * ...
            localCDF(centerIntensity + 1)));

    end

end

%% Calculate Useful Statistics

originalStd = std(double(checkerImage(:)));

globalStd = std(double(globalEqualized(:)));

localStd = std(double(localEqualized(:)));

%% Display Results

figure('Color', 'w', ...
    'Position', [50 150 1600 520]);

tiledlayout(1,3, ...
    'TileSpacing', 'compact', ...
    'Padding', 'compact');

%% Original

nexttile;

imshow(checkerImage, [0 255]);

formatImagePlot( ...
    'Original Checker Board', ...
    'Pixel Column', ...
    'Pixel Row');

%% Global Histogram Equalization

nexttile;

imshow(globalEqualized, [0 255]);

formatImagePlot( ...
    'Global Histogram Equalization', ...
    'Pixel Column', ...
    'Pixel Row');

%% Local Histogram Equalization

nexttile;

imshow(localEqualized, [0 255]);

formatImagePlot( ...
    'Local Histogram Equalization: 3 x 3', ...
    'Pixel Column', ...
    'Pixel Row');

%% Overall Figure Title

sgtitle( ...
    'Part D: Checker Board - Global vs Local Histogram Equalization', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

%% Save Figure

figureName = ...
    'Maaz_LE5_Figure7_CheckerBoard_Histogram_Equalization.png';

exportgraphics(gcf, ...
    figureName, ...
    'Resolution', 300);

%% Compact Command Window Results

fprintf('LE5 PART D - HISTOGRAM EQUALIZATION\n\n');

fprintf('Image size: %d x %d\n', ...
    rows, columns);

fprintf('Local neighborhood: 3 x 3\n');
fprintf('Border handling: zero padding\n\n');

fprintf('Original range: %d to %d\n', ...
    min(checkerImage(:)), ...
    max(checkerImage(:)));

fprintf('Global equalized range: %d to %d\n', ...
    min(globalEqualized(:)), ...
    max(globalEqualized(:)));

fprintf('Local equalized range: %d to %d\n\n', ...
    min(localEqualized(:)), ...
    max(localEqualized(:)));

fprintf('Standard deviation:\n');
fprintf('Original: %.2f\n', originalStd);
fprintf('Global:   %.2f\n', globalStd);
fprintf('Local:    %.2f\n', localStd);