%% EGR 432/532 - Biomedical Imaging and Image Processing
% Learning Exercise #7 - Edge Detection
% Part B: Smoothed Gradient Image
%
% Name: Maaz Bin Fazal
% Instructor: Dr. Samhita Rhodes
%
% Description:
% This script displays the original Building.tif image, applies a
% 5 x 5 averaging filter, and then applies the Sobel masks specified
% in Learning Exercise #7. The x- and y-direction gradients,
% gradient magnitude, and gradient angle are displayed.
%
% The completed figure is saved automatically in the same folder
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

fprintf('\nProject folder:\n%s\n\n', projectFolder);


%% Load Original Image

imagePath = fullfile(projectFolder, 'Building.tif');

I = imread(imagePath);

if size(I,3) == 3
    I = rgb2gray(I);
end

I = double(I);


%% Apply 5 x 5 Averaging Filter

avgFilter = ones(5,5) / 25;

Ismooth = imfilter(I, avgFilter, ...
    'replicate', 'corr');


%% Sobel Masks
% Left mask in the LE7 handout -> gx
% Right mask in the LE7 handout -> gy

hx = [-1 -2 -1;
       0  0  0;
       1  2  1];

hy = [-1  0  1;
      -2  0  2;
      -1  0  1];


%% Compute Gradient Components of Smoothed Image

gx = imfilter(Ismooth, hx, ...
    'replicate', 'corr');

gy = imfilter(Ismooth, hy, ...
    'replicate', 'corr');


%% Compute Gradient Magnitude
% Required by LE7:
% M(x,y) = |gx| + |gy|

M = abs(gx) + abs(gy);


%% Compute Gradient Angle

alpha = atan2(gy, gx);
alphaDeg = rad2deg(alpha);


%% Command Window Output

fprintf('LE7 - Part B: Smoothed Gradient Image\n');
fprintf('---------------------------------------------\n');

fprintf('Image size: %d rows x %d columns\n', ...
    size(I,1), size(I,2));

fprintf('Original intensity range: %.2f to %.2f\n', ...
    min(I(:)), max(I(:)));

fprintf('Smoothed intensity range: %.2f to %.2f\n', ...
    min(Ismooth(:)), max(Ismooth(:)));

fprintf('gx range after smoothing: %.2f to %.2f\n', ...
    min(gx(:)), max(gx(:)));

fprintf('gy range after smoothing: %.2f to %.2f\n', ...
    min(gy(:)), max(gy(:)));

fprintf('Maximum smoothed gradient magnitude: %.2f\n', ...
    max(M(:)));

fprintf('Gradient angle range: %.2f to %.2f degrees\n', ...
    min(alphaDeg(:)), max(alphaDeg(:)));


%% Create Figure

fig = figure( ...
    'Color', 'w', ...
    'Name', 'LE7 Part B - Smoothed Gradient Image', ...
    'Position', [50 50 1500 900]);


%% Tiled Layout

t = tiledlayout(fig, 2, 3, ...
    'TileSpacing', 'loose', ...
    'Padding', 'loose');

t.OuterPosition = [0.03 0.03 0.94 0.87];


%% 1. Original Building Image

nexttile;

imagesc(I);

formatImagePlot( ...
    'Original Building Image', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% 2. Smoothed Building Image

nexttile;

imagesc(Ismooth);

formatImagePlot( ...
    '5 x 5 Smoothed Building Image', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% 3. X-Direction Gradient

nexttile;

imagesc(gx);

formatImagePlot( ...
    'Smoothed X-Direction Gradient, g_x', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% 4. Y-Direction Gradient

nexttile;

imagesc(gy);

formatImagePlot( ...
    'Smoothed Y-Direction Gradient, g_y', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% 5. Gradient Magnitude

nexttile;

imagesc(M);

formatImagePlot( ...
    'Smoothed Gradient Magnitude, |g_x| + |g_y|', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% 6. Gradient Angle

nexttile;

imagesc(alphaDeg);

formatImagePlot( ...
    'Smoothed Gradient Angle (degrees)', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% Overall Figure Title

annotation(fig, ...
    'textbox', ...
    [0.10 0.925 0.80 0.055], ...
    'String', ...
    'Learning Exercise #7 - Part B: Smoothed Gradient Image', ...
    'HorizontalAlignment', 'center', ...
    'VerticalAlignment', 'middle', ...
    'FontSize', 17, ...
    'FontWeight', 'bold', ...
    'EdgeColor', 'none');


%% Finish Rendering

drawnow;


%% Save Corrected Figure

outputFile = fullfile( ...
    projectFolder, ...
    'LE7_PartB_Smoothed_Gradient_Image.png');

exportgraphics(fig, ...
    outputFile, ...
    'Resolution', 300);

fprintf('\nFigure successfully saved as:\n%s\n', ...
    outputFile);