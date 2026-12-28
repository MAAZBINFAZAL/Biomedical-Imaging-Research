%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Image Transformations - Part B3
% Filename: Maaz_LE3_PartB3.m
% Description:
% This script applies affine shear transformations to Letter_T.tif
% using MATLAB's built-in imtransform function. The image is sheared
% horizontally to the left, vertically downward, and in both the
% horizontal and vertical directions.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

%% Command Window Header

fprintf('====================================================\n');
fprintf('LE3 PART B3 - SHEAR USING IMTRANSFORM\n');
fprintf('====================================================\n');

%% Load Image

fprintf('Loading Letter_T.tif...\n');

letterT = imread('Letter_T.tif');

fprintf('Image loaded successfully.\n');
fprintf('Original image size: %d rows x %d columns\n', ...
    size(letterT,1), size(letterT,2));

%% Case A - Horizontal Shear to the Left

% For a horizontal shear, the x-coordinate changes as a function
% of the y-coordinate. A negative shear factor moves the lower
% portions of the image toward the left.

horizontalFactor = -3;

THorizontalLeft = [1                 0  0;
                   horizontalFactor 1  0;
                   0                 0  1];

tformHorizontalLeft = maketform('affine', THorizontalLeft);

horizontalLeft = imtransform(letterT, tformHorizontalLeft, ...
    'bilinear', ...
    'XYScale', 1, ...
    'FillValues', 0);

fprintf('Horizontal shear to the left completed using imtransform.\n');

%% Case B - Vertical Shear Down

% For a vertical shear, the y-coordinate changes as a function
% of the x-coordinate. A positive shear factor moves pixels
% downward as the horizontal position increases.

verticalFactor = 3;

TVerticalDown = [1  verticalFactor  0;
                 0  1               0;
                 0  0               1];

tformVerticalDown = maketform('affine', TVerticalDown);

verticalDown = imtransform(letterT, tformVerticalDown, ...
    'bilinear', ...
    'XYScale', 1, ...
    'FillValues', 0);

fprintf('Vertical shear down completed using imtransform.\n');

%% Case C - Horizontal Left and Vertical Down

% Combine the horizontal-left and vertical-down shear components.

horizontalCombined = -2;
verticalCombined = 2;

TCombined = [1                   verticalCombined  0;
             horizontalCombined  1                 0;
             0                   0                 1];

tformCombined = maketform('affine', TCombined);

combinedShear = imtransform(letterT, tformCombined, ...
    'bilinear', ...
    'XYScale', 1, ...
    'FillValues', 0);

fprintf(['Combined horizontal-left and vertical-down shear ' ...
    'completed using imtransform.\n']);

%% Display Results

figure('Color', 'w', ...
    'Position', [50 50 1500 1000]);

tiledlayout(2,2, ...
    'TileSpacing', 'loose', ...
    'Padding', 'compact');

%% Original Image

nexttile;

imagesc(letterT);

formatImagePlot('Original Letter T', ...
    'Pixel Column', 'Pixel Row');

%% Horizontal Shear Left

nexttile;

imagesc(horizontalLeft);

formatImagePlot( ...
    'imtransform: Horizontal Shear Left', ...
    'Pixel Column', 'Pixel Row');

%% Vertical Shear Down

nexttile;

imagesc(verticalDown);

formatImagePlot( ...
    'imtransform: Vertical Shear Down', ...
    'Pixel Column', 'Pixel Row');

%% Combined Horizontal and Vertical Shear

nexttile;

imagesc(combinedShear);

formatImagePlot( ...
    'imtransform: Horizontal Left + Vertical Down', ...
    'Pixel Column', 'Pixel Row');

%% Overall Figure Title

sgtitle( ...
    ['Part B3: Letter T - Directional Shear Transformations ' ...
     'Using imtransform'], ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

%% Save Figure

exportgraphics(gcf, ...
    'Maaz_LE3_Figure6_imtransform_Shear.png', ...
    'Resolution', 300);

%% Command Window Results

fprintf('\n---------------- RESULTS ----------------\n');

fprintf('Original image size: %d rows x %d columns\n\n', ...
    size(letterT,1), size(letterT,2));

%% Case A Results

fprintf('Case A - Horizontal Shear to the Left\n');
fprintf('Horizontal shear factor = %g\n', horizontalFactor);

fprintf('Transformation matrix:\n');
disp(THorizontalLeft);

fprintf('Output size: %d rows x %d columns\n\n', ...
    size(horizontalLeft,1), size(horizontalLeft,2));

%% Case B Results

fprintf('Case B - Vertical Shear Down\n');
fprintf('Vertical shear factor = %g\n', verticalFactor);

fprintf('Transformation matrix:\n');
disp(TVerticalDown);

fprintf('Output size: %d rows x %d columns\n\n', ...
    size(verticalDown,1), size(verticalDown,2));

%% Case C Results

fprintf('Case C - Horizontal Left and Vertical Down\n');
fprintf('Horizontal shear factor = %g\n', horizontalCombined);
fprintf('Vertical shear factor = %g\n', verticalCombined);

fprintf('Transformation matrix:\n');
disp(TCombined);

fprintf('Output size: %d rows x %d columns\n\n', ...
    size(combinedShear,1), size(combinedShear,2));

%% Transformation Settings

fprintf('Transformation settings:\n');
fprintf('MATLAB function: imtransform\n');
fprintf('Interpolation method: bilinear\n');
fprintf('XYScale: 1\n');

fprintf('\nFigure saved as:\n');
fprintf('Maaz_LE3_Figure6_imtransform_Shear.png\n');

fprintf('\nPART B3 COMPLETED SUCCESSFULLY\n');
fprintf('====================================================\n');