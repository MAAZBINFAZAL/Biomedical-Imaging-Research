%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Image Transformations - Part B3
% Filename: Maaz_LE3_PartB3.m
% Description:
% This script repeats the three affine shear transformations of Letter_T
% using MATLAB's imtransform function. The results are displayed with the
% original image for comparison. Bilinear interpolation and an XY pixel
% scale of 1 are used for each transformation.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

fprintf('\n====================================================\n');
fprintf('LE3 PART B3 - SHEAR USING IMTRANSFORM\n');
fprintf('====================================================\n');

%% Load Image

fprintf('Loading Letter_T.tif...\n');

letterT = imread('Letter_T.tif');

% Convert to grayscale if the input image is RGB.
if ndims(letterT) == 3
    letterT = rgb2gray(letterT);
end

[rows, columns] = size(letterT);

fprintf('Image loaded successfully.\n');
fprintf('Original image size: %d rows x %d columns\n', ...
    rows, columns);

%% Case A - Vertical Shear

sv1 = 3;
sh1 = 0;

Tvertical = [1   sv1   0;
             sh1 1     0;
             0   0     1];

tformVertical = maketform('affine', Tvertical');

verticalShear = imtransform(letterT, ...
    tformVertical, ...
    'bilinear', ...
    'XYScale', 1);

fprintf('Vertical shear completed using imtransform.\n');

%% Case B - Horizontal Shear

sv2 = 0;
sh2 = 4;

Thorizontal = [1   sv2   0;
               sh2 1     0;
               0   0     1];

tformHorizontal = maketform('affine', Thorizontal');

horizontalShear = imtransform(letterT, ...
    tformHorizontal, ...
    'bilinear', ...
    'XYScale', 1);

fprintf('Horizontal shear completed using imtransform.\n');

%% Case C - Combined Shear

sv3 = 2;
sh3 = 4;

Tcombined = [1   sv3   0;
             sh3 1     0;
             0   0     1];

tformCombined = maketform('affine', Tcombined');

combinedShear = imtransform(letterT, ...
    tformCombined, ...
    'bilinear', ...
    'XYScale', 1);

fprintf('Combined shear completed using imtransform.\n');

%% Display Results

figure('Color', 'w', ...
    'Position', [100 50 1200 900]);

t = tiledlayout(2,2, ...
    'TileSpacing', 'compact', ...
    'Padding', 'compact');

%% Original Image

nexttile(t,1);

imagesc(letterT);

formatImagePlot('Original Letter T', ...
    'Pixel Column', 'Pixel Row');

%% Vertical Shear

nexttile(t,2);

imagesc(verticalShear);

formatImagePlot('imtransform: s_v = 3, s_h = 0', ...
    'Pixel Column', 'Pixel Row');

%% Horizontal Shear

nexttile(t,3);

imagesc(horizontalShear);

formatImagePlot('imtransform: s_v = 0, s_h = 4', ...
    'Pixel Column', 'Pixel Row');

%% Combined Shear

nexttile(t,4);

imagesc(combinedShear);

formatImagePlot('imtransform: s_v = 2, s_h = 4', ...
    'Pixel Column', 'Pixel Row');

sgtitle(t, ...
    'Part B3: Letter T - Shear Transformations Using imtransform', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

%% Save Complete Figure

figureName = 'Maaz_LE3_Figure6_imtransform_Shear.png';

exportgraphics(gcf, figureName, ...
    'Resolution', 300);

%% Display Results in Command Window

fprintf('\n---------------- RESULTS ----------------\n');

fprintf('Original image size: %d rows x %d columns\n', ...
    rows, columns);

%% Case A Results

fprintf('\nCase A - Vertical Shear\n');

fprintf('sv = %g, sh = %g\n', ...
    sv1, sh1);

fprintf('Transformation matrix:\n');
disp(Tvertical);

fprintf('Output size: %d rows x %d columns\n', ...
    size(verticalShear,1), ...
    size(verticalShear,2));

%% Case B Results

fprintf('\nCase B - Horizontal Shear\n');

fprintf('sv = %g, sh = %g\n', ...
    sv2, sh2);

fprintf('Transformation matrix:\n');
disp(Thorizontal);

fprintf('Output size: %d rows x %d columns\n', ...
    size(horizontalShear,1), ...
    size(horizontalShear,2));

%% Case C Results

fprintf('\nCase C - Combined Shear\n');

fprintf('sv = %g, sh = %g\n', ...
    sv3, sh3);

fprintf('Transformation matrix:\n');
disp(Tcombined);

fprintf('Output size: %d rows x %d columns\n', ...
    size(combinedShear,1), ...
    size(combinedShear,2));

%% Transformation Information

fprintf('\nTransformation settings:\n');
fprintf('MATLAB function: imtransform\n');
fprintf('Interpolation method: bilinear\n');
fprintf('XYScale: 1\n');

fprintf('\nFigure saved as:\n');
fprintf('%s\n', figureName);

fprintf('\nPART B3 COMPLETED SUCCESSFULLY\n');
fprintf('====================================================\n');