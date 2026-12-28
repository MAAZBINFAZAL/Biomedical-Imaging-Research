%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Image Transformations - Part B1
% Filename: Maaz_LE3_PartB1.m
%
% Description:
% This script applies a geometric transformation to Letter_T.tif using
% a transformation matrix and compares the result with MATLAB built-in
% image resizing and rotation functions.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

fprintf('\n====================================================\n');
fprintf('LE3 PART B1 - GEOMETRIC TRANSFORMATION\n');
fprintf('====================================================\n');

%% Load Letter T Image

fprintf('Loading Letter_T.tif...\n');

letterT = imread('Letter_T.tif');

if ndims(letterT) == 3
    letterT = rgb2gray(letterT);
end

fprintf('Image loaded successfully.\n');

[rows, columns] = size(letterT);

fprintf('Original image size: %d rows x %d columns\n', ...
    rows, columns);

%% Transformation Parameters

alpha = 30;

horizontalScale = 1.25;

fprintf('Rotation angle: %.0f degrees counter-clockwise\n', alpha);
fprintf('Horizontal scale factor: %.2f\n', horizontalScale);

%% Method 1 - Transformation Matrix

theta = deg2rad(alpha);

T = [horizontalScale*cos(theta),  sin(theta), 0;
    -horizontalScale*sin(theta),  cos(theta), 0;
     0,                           0,          1];

fprintf('Transformation matrix created.\n');

tform = affine2d(T');

matrixResult = imwarp(letterT, tform);

fprintf('Matrix transformation completed.\n');

%% Method 2 - MATLAB Built-In Functions

builtInScaled = imresize(letterT, ...
    [rows round(columns*horizontalScale)], ...
    'bilinear');

builtInResult = imrotate(builtInScaled, ...
    alpha, ...
    'bilinear', ...
    'loose');

fprintf('MATLAB built-in transformation completed.\n');

%% Display Results

figure('Color', 'w', ...
    'Position', [50 150 1500 500]);

tiledlayout(1,3, ...
    'TileSpacing', 'compact', ...
    'Padding', 'compact');

%% Original Image

nexttile;

imagesc(letterT);

formatImagePlot('Original Letter T', ...
    'Pixel Column', 'Pixel Row');

%% Matrix Method

nexttile;

imagesc(matrixResult);

formatImagePlot('Matrix Method: 30 deg CCW, 25% Horizontal Stretch', ...
    'Pixel Column', 'Pixel Row');

%% MATLAB Built-In Method

nexttile;

imagesc(builtInResult);

formatImagePlot('imresize + imrotate: Bilinear, Loose', ...
    'Pixel Column', 'Pixel Row');

sgtitle('Part B1: Letter T - Rotation and Horizontal Scaling', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

%% Save Complete Figure

figureName = 'Maaz_LE3_Figure4_Rotation_Scaling.png';

exportgraphics(gcf, figureName, ...
    'Resolution', 300);

%% Display Results in Command Window

fprintf('\n---------------- RESULTS ----------------\n');

fprintf('Original image size: %d rows x %d columns\n', ...
    rows, columns);

fprintf('\nTransformation settings:\n');

fprintf('Rotation: %.0f degrees counter-clockwise\n', alpha);

fprintf('Horizontal stretch: 25 percent\n');

fprintf('Horizontal scale factor: %.2f\n', horizontalScale);

fprintf('\nTransformation matrix:\n');

disp(T);

fprintf('Matrix result size: %d rows x %d columns\n', ...
    size(matrixResult,1), size(matrixResult,2));

fprintf('Built-in result size: %d rows x %d columns\n', ...
    size(builtInResult,1), size(builtInResult,2));

fprintf('\nBuilt-in interpolation: bilinear\n');

fprintf('imrotate bounding option: loose\n');

fprintf('\nFigure saved as:\n%s\n', figureName);

fprintf('\nPART B1 COMPLETED SUCCESSFULLY\n');

fprintf('====================================================\n');