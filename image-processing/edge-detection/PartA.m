%% EGR 432/532 - Biomedical Imaging and Image Processing
% Learning Exercise #7 - Edge Detection
% Part A: Gradient Image
%
% Name: Maaz Bin Fazal
% Instructor: Dr. Samhita Rhodes
%
% Description:
% This script applies the Sobel gradient masks to Building.tif to obtain
% the x- and y-direction gradient components. The gradient magnitude
% and gradient angle images are then calculated and displayed.
%
% The final grouped figure is automatically saved in the same folder
% as this MATLAB script.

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


%% Compute Gradient Components

gx = imfilter(I, hx, 'replicate', 'corr');
gy = imfilter(I, hy, 'replicate', 'corr');


%% Compute Gradient Magnitude

M = abs(gx) + abs(gy);


%% Compute Gradient Angle

alpha = atan2(gy, gx);
alphaDeg = rad2deg(alpha);


%% Command Window Output

fprintf('\nLE7 - Part A: Gradient Image\n');
fprintf('---------------------------------------------\n');

fprintf('Image size: %d rows x %d columns\n', ...
    size(I,1), size(I,2));

fprintf('Original intensity range: %.2f to %.2f\n', ...
    min(I(:)), max(I(:)));

fprintf('gx range: %.2f to %.2f\n', ...
    min(gx(:)), max(gx(:)));

fprintf('gy range: %.2f to %.2f\n', ...
    min(gy(:)), max(gy(:)));

fprintf('Maximum gradient magnitude: %.2f\n', ...
    max(M(:)));

fprintf('Gradient angle range: %.2f to %.2f degrees\n', ...
    min(alphaDeg(:)), max(alphaDeg(:)));


%% Create Figure

fig = figure( ...
    'Color', 'w', ...
    'Name', 'LE7 Part A - Gradient Image', ...
    'Position', [50 50 1500 900]);


%% Tiled Layout

t = tiledlayout(fig, 2, 3, ...
    'TileSpacing', 'loose', ...
    'Padding', 'loose');

% Move the tiled plots downward to reserve space for the main title
t.OuterPosition = [0.03 0.03 0.94 0.87];


%% Original Image

nexttile;

imagesc(I);

formatImagePlot( ...
    'Original Building Image', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% X-Direction Gradient

nexttile;

imagesc(gx);

formatImagePlot( ...
    'X-Direction Gradient, g_x', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% Y-Direction Gradient

nexttile;

imagesc(gy);

formatImagePlot( ...
    'Y-Direction Gradient, g_y', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% Gradient Magnitude

nexttile;

imagesc(M);

formatImagePlot( ...
    'Gradient Magnitude, |g_x| + |g_y|', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% Gradient Angle

nexttile;

imagesc(alphaDeg);

formatImagePlot( ...
    'Gradient Angle (degrees)', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% Empty Sixth Tile

nexttile;
axis off;


%% Overall Figure Title
% Separate annotation prevents overlap with subplot titles.

annotation(fig, ...
    'textbox', ...
    [0.10 0.925 0.80 0.055], ...
    'String', ...
    'Learning Exercise #7 - Part A: Gradient Image', ...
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
    'LE7_PartA_Gradient_Image.png');

exportgraphics(fig, ...
    outputFile, ...
    'Resolution', 300);

fprintf('\nFigure successfully saved as:\n%s\n', outputFile);