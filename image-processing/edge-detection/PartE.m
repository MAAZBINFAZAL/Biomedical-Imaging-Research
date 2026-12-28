%% EGR 432/532 - Biomedical Imaging and Image Processing
% Learning Exercise #7 - Edge Detection
% Part E: MATLAB Implementation
%
% Name: Maaz Bin Fazal
% Instructor: Dr. Samhita Rhodes
%
% Description:
% This script compares five MATLAB edge detection methods on blood1.tif:
% Sobel, Prewitt, Roberts, Laplacian of Gaussian (LoG), and Canny.
%
% Thresholds were selected empirically by progressively increasing
% each threshold until further increases caused noticeable loss or
% fragmentation of important blood-cell boundaries.
%
% The final comparison figure is automatically saved in the same
% project folder.

clear;
clc;
close all;


%% Locate Project Folder

scriptPath = mfilename('fullpath');
projectFolder = fileparts(scriptPath);

if isempty(projectFolder)
    projectFolder = pwd;
end

fprintf('\nProject folder:\n%s\n\n', projectFolder);


%% Load Blood Cell Image

imagePath = fullfile(projectFolder, 'blood1.tif');

I = imread(imagePath);

if size(I,3) == 3
    I = rgb2gray(I);
end

I = im2double(I);


%% Final Empirically Selected Thresholds

sobelThreshold   = 0.16;
prewittThreshold = 0.16;
robertsThreshold = 0.13;
logThreshold     = 0.017;

cannyThreshold = [0.50 0.60];


%% Apply Edge Detectors

BW_sobel = edge(I, ...
    'sobel', sobelThreshold);

BW_prewitt = edge(I, ...
    'prewitt', prewittThreshold);

BW_roberts = edge(I, ...
    'roberts', robertsThreshold);

BW_log = edge(I, ...
    'log', logThreshold);

BW_canny = edge(I, ...
    'canny', cannyThreshold);


%% Command Window Output

fprintf('LE7 - Part E: MATLAB Edge Detection Comparison\n');
fprintf('--------------------------------------------------\n');

fprintf('Image size: %d rows x %d columns\n', ...
    size(I,1), size(I,2));

fprintf('Intensity range: %.4f to %.4f\n', ...
    min(I(:)), max(I(:)));


%% Final Thresholds

fprintf('\nFinal empirically selected thresholds:\n');

fprintf('Sobel threshold:   %.3f\n', ...
    sobelThreshold);

fprintf('Prewitt threshold: %.3f\n', ...
    prewittThreshold);

fprintf('Roberts threshold: %.3f\n', ...
    robertsThreshold);

fprintf('LoG threshold:     %.3f\n', ...
    logThreshold);

fprintf('Canny thresholds:  [%.2f %.2f]\n', ...
    cannyThreshold(1), cannyThreshold(2));


%% Detected Edge Pixel Counts

fprintf('\nDetected edge pixels:\n');

fprintf('Sobel:   %d\n', ...
    nnz(BW_sobel));

fprintf('Prewitt: %d\n', ...
    nnz(BW_prewitt));

fprintf('Roberts: %d\n', ...
    nnz(BW_roberts));

fprintf('LoG:     %d\n', ...
    nnz(BW_log));

fprintf('Canny:   %d\n', ...
    nnz(BW_canny));


%% Create Final Comparison Figure

fig = figure( ...
    'Color', 'w', ...
    'Name', 'LE7 Part E - Edge Detector Comparison', ...
    'Position', [50 50 1500 900]);


%% Tiled Layout

t = tiledlayout(fig, 2, 3, ...
    'TileSpacing', 'loose', ...
    'Padding', 'loose');

t.OuterPosition = [0.03 0.03 0.94 0.87];


%% 1. Original Blood Cell Image

nexttile;

imagesc(I);

formatImagePlot( ...
    'Original Blood Cell Image', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% 2. Sobel

nexttile;

imagesc(BW_sobel);

formatImagePlot( ...
    sprintf('Sobel, Threshold = %.2f', ...
    sobelThreshold), ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, false);


%% 3. Prewitt

nexttile;

imagesc(BW_prewitt);

formatImagePlot( ...
    sprintf('Prewitt, Threshold = %.2f', ...
    prewittThreshold), ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, false);


%% 4. Roberts

nexttile;

imagesc(BW_roberts);

formatImagePlot( ...
    sprintf('Roberts, Threshold = %.2f', ...
    robertsThreshold), ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, false);


%% 5. LoG

nexttile;

imagesc(BW_log);

formatImagePlot( ...
    sprintf('LoG, Threshold = %.3f', ...
    logThreshold), ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, false);


%% 6. Canny

nexttile;

imagesc(BW_canny);

formatImagePlot( ...
    sprintf('Canny, Thresholds = [%.2f %.2f]', ...
    cannyThreshold(1), cannyThreshold(2)), ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, false);


%% Overall Figure Title

annotation(fig, ...
    'textbox', ...
    [0.10 0.925 0.80 0.055], ...
    'String', ...
    'Learning Exercise #7 - Part E: MATLAB Edge Detector Comparison', ...
    'HorizontalAlignment', 'center', ...
    'VerticalAlignment', 'middle', ...
    'FontSize', 17, ...
    'FontWeight', 'bold', ...
    'EdgeColor', 'none');


%% Finish Rendering

drawnow;


%% Save Final Figure

outputFile = fullfile( ...
    projectFolder, ...
    'LE7_PartE_Final_Edge_Comparison.png');

exportgraphics(fig, ...
    outputFile, ...
    'Resolution', 300);


%% Completion Message

fprintf('\nFinal Part E figure successfully saved as:\n%s\n', ...
    outputFile);