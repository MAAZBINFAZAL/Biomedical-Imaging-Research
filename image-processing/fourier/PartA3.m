%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Image Transformations - Part A3
% Filename: Maaz_LE3_PartA3.m
% Description:
% This script applies gamma intensity transformations to a spine MRI
% using gamma values of 0.6, 0.4, and 0.3 and compares the transformed
% images with the original image.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

fprintf('\n====================================================\n');
fprintf('LE3 PART A3 - GAMMA TRANSFORMATION\n');
fprintf('====================================================\n');

%% Load Spine MRI

fprintf('Loading SpineMRI.tif...\n');

spineMRI = imread('SpineMRI.tif');

spineDouble = double(spineMRI);

fprintf('Image loaded successfully.\n');

%% Normalize Image

maxIntensity = max(spineDouble(:));

spineNormalized = spineDouble / maxIntensity;

fprintf('Image normalized to the range 0 to 1.\n');

%% Gamma Transformations

c = 1;

gamma1 = 0.6;
gamma2 = 0.4;
gamma3 = 0.3;

spineGamma06 = c * spineNormalized.^gamma1;
spineGamma04 = c * spineNormalized.^gamma2;
spineGamma03 = c * spineNormalized.^gamma3;

fprintf('Gamma = 0.6 transformation calculated.\n');
fprintf('Gamma = 0.4 transformation calculated.\n');
fprintf('Gamma = 0.3 transformation calculated.\n');

%% Display Results

figure('Color', 'w', ...
    'Position', [25 150 1600 500]);

tiledlayout(1,4, ...
    'TileSpacing', 'compact', ...
    'Padding', 'compact');

% Original Image

nexttile;

imagesc(spineNormalized);

formatImagePlot('Original Spine MRI', ...
    'Pixel Column', 'Pixel Row');

caxis([0 1]);

% Gamma = 0.6

nexttile;

imagesc(spineGamma06);

formatImagePlot('Gamma = 0.6', ...
    'Pixel Column', 'Pixel Row');

caxis([0 1]);

% Gamma = 0.4

nexttile;

imagesc(spineGamma04);

formatImagePlot('Gamma = 0.4', ...
    'Pixel Column', 'Pixel Row');

caxis([0 1]);

% Gamma = 0.3

nexttile;

imagesc(spineGamma03);

formatImagePlot('Gamma = 0.3', ...
    'Pixel Column', 'Pixel Row');

caxis([0 1]);

sgtitle('Part A3: Spine MRI - Gamma Intensity Transformations', ...
    'FontWeight', 'bold', ...
    'FontSize', 14);

%% Save Complete Figure

figureName = 'Maaz_LE3_Figure3_Gamma_Transformation.png';

exportgraphics(gcf, figureName, ...
    'Resolution', 300);

%% Display Results in Command Window

fprintf('\n---------------- RESULTS ----------------\n');

fprintf('Image size: %d rows x %d columns\n', ...
    size(spineMRI,1), size(spineMRI,2));

fprintf('Original intensity range: %.4f to %.4f\n', ...
    min(spineDouble(:)), ...
    max(spineDouble(:)));

fprintf('Normalized intensity range: %.4f to %.4f\n', ...
    min(spineNormalized(:)), ...
    max(spineNormalized(:)));

fprintf('\nGamma transformation settings:\n');
fprintf('c = %.0f\n', c);
fprintf('Gamma 1 = %.1f\n', gamma1);
fprintf('Gamma 2 = %.1f\n', gamma2);
fprintf('Gamma 3 = %.1f\n', gamma3);

fprintf('\nGamma 0.6 range: %.4f to %.4f\n', ...
    min(spineGamma06(:)), max(spineGamma06(:)));

fprintf('Gamma 0.4 range: %.4f to %.4f\n', ...
    min(spineGamma04(:)), max(spineGamma04(:)));

fprintf('Gamma 0.3 range: %.4f to %.4f\n', ...
    min(spineGamma03(:)), max(spineGamma03(:)));

fprintf('\nFigure saved as:\n%s\n', figureName);

fprintf('\nPART A3 COMPLETED SUCCESSFULLY\n');
fprintf('====================================================\n');