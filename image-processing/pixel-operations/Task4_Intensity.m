%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Changing Intensity Resolution
% Filename: LE1_Task4_Intensity.m
% Description: Compare CT images quantized at 8 through 1 bits.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
clc;
close all;

% Define the original bit depth and common display limits.
originalBits = 8;
maximumIntensity = 2^originalBits - 1;
intensityLimits = [0 maximumIntensity];

% Load the original image without changing its dimensions.
originalImage = double(imread('CTSkull.tif'));

assert(isequal(size(originalImage), [452 374]), ...
    'The supplied CT image should have 452 rows and 374 columns.');

figure('Color', 'w', 'Position', [50 50 1400 800]);

% Quantize directly from the original image at each bit depth.
for bits = originalBits:-1:1

    numberOfLevels = 2^bits;
    binWidth = 2^(originalBits - bits);

    % Assign pixels to discrete intensity bins.
    quantizedIndex = floor(originalImage / binWidth);

    % Map the available levels onto 0-255 for consistent display.
    quantizedImage = quantizedIndex * ...
        maximumIntensity / (numberOfLevels - 1);

    subplot(2, 4, originalBits - bits + 1);
    imagesc(quantizedImage, intensityLimits);

    if bits == originalBits
        formatImagePlot('Original: 8 bits, 256 levels');
    else
        formatImagePlot(sprintf('%d bits, %d levels', ...
            bits, numberOfLevels));
    end

    % Print the bit depth, available levels, and image dimensions.
    fprintf('%d bits | %3d levels | %d rows x %d columns\n', ...
        bits, numberOfLevels, ...
        size(quantizedImage, 1), size(quantizedImage, 2));
end