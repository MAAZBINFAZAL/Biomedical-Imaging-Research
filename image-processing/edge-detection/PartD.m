%% EGR 432/532 - Biomedical Imaging and Image Processing
% Learning Exercise #7 - Edge Detection
% Part D: Combining Gradient and Thresholding
%
% Name: Maaz Bin Fazal
% Instructor: Dr. Samhita Rhodes
%
% Description:
% This script computes the Sobel gradient magnitude of Building.tif
% before and after 5 x 5 averaging. Each magnitude image is then
% thresholded at 33 percent of its own maximum value, as required
% by the Learning Exercise.
%
% Pixels above the threshold are set to 255 and all remaining pixels
% are set to 0. The final grouped figure is saved automatically in
% the same project folder.

clear;
clc;
close all;


%% Locate Project Folder

scriptPath = mfilename('fullpath');
projectFolder = fileparts(scriptPath);

if isempty(projectFolder)
    projectFolder = pwd;
end


%% Load Image

imagePath = fullfile(projectFolder, 'Building.tif');

I = imread(imagePath);

if size(I,3) == 3
    I = rgb2gray(I);
end

I = double(I);


%% Sobel Masks

hx = [-1 -2 -1;
       0  0  0;
       1  2  1];

hy = [-1  0  1;
      -2  0  2;
      -1  0  1];


%% Part A Gradient Magnitude

gxA = imfilter(I, hx, 'replicate', 'corr');
gyA = imfilter(I, hy, 'replicate', 'corr');

MA = abs(gxA) + abs(gyA);


%% Part B: Smooth with 5 x 5 Averaging Filter

avgFilter = ones(5,5) / 25;

Ismooth = imfilter(I, avgFilter, 'replicate', 'corr');

gxB = imfilter(Ismooth, hx, 'replicate', 'corr');
gyB = imfilter(Ismooth, hy, 'replicate', 'corr');

MB = abs(gxB) + abs(gyB);


%% Compute 33 Percent Thresholds

thresholdA = 0.33 * max(MA(:));
thresholdB = 0.33 * max(MB(:));


%% Threshold Part A Magnitude

BW_A = zeros(size(MA));

BW_A(MA > thresholdA) = 255;


%% Threshold Part B Magnitude

BW_B = zeros(size(MB));

BW_B(MB > thresholdB) = 255;


%% Command Window Output

fprintf('\nLE7 - Part D: Gradient Thresholding\n');
fprintf('---------------------------------------------\n');

fprintf('Part A maximum gradient magnitude: %.2f\n', ...
    max(MA(:)));

fprintf('Part A threshold (33%%): %.2f\n', ...
    thresholdA);

fprintf('Part B maximum gradient magnitude: %.2f\n', ...
    max(MB(:)));

fprintf('Part B threshold (33%%): %.2f\n', ...
    thresholdB);

fprintf('Part A detected edge pixels: %d\n', ...
    nnz(BW_A));

fprintf('Part B detected edge pixels: %d\n', ...
    nnz(BW_B));


%% Create Figure

fig = figure( ...
    'Color', 'w', ...
    'Name', 'LE7 Part D - Gradient Thresholding', ...
    'Position', [50 50 1500 900]);


%% Tiled Layout

t = tiledlayout(fig, 2, 2, ...
    'TileSpacing', 'loose', ...
    'Padding', 'loose');

t.OuterPosition = [0.05 0.05 0.90 0.85];


%% Part A Gradient Magnitude

nexttile;

imagesc(MA);

formatImagePlot( ...
    'Part A: Gradient Magnitude', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% Part A Thresholded Image

nexttile;

imagesc(BW_A);

formatImagePlot( ...
    'Part A: Thresholded at 33% of Maximum', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% Part B Smoothed Gradient Magnitude

nexttile;

imagesc(MB);

formatImagePlot( ...
    'Part B: Smoothed Gradient Magnitude', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% Part B Thresholded Image

nexttile;

imagesc(BW_B);

formatImagePlot( ...
    'Part B: Thresholded at 33% of Maximum', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% Overall Figure Title

annotation(fig, ...
    'textbox', ...
    [0.10 0.925 0.80 0.055], ...
    'String', ...
    'Learning Exercise #7 - Part D: Gradient Thresholding', ...
    'HorizontalAlignment', 'center', ...
    'VerticalAlignment', 'middle', ...
    'FontSize', 17, ...
    'FontWeight', 'bold', ...
    'EdgeColor', 'none');


%% Finish Rendering

drawnow;


%% Save Figure

outputFile = fullfile( ...
    projectFolder, ...
    'LE7_PartD_Gradient_Thresholding.png');

exportgraphics(fig, ...
    outputFile, ...
    'Resolution', 300);

fprintf('\nFigure successfully saved as:\n%s\n', outputFile);