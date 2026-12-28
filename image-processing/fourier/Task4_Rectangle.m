% Title: Rectangle Fourier Spectrum and Rotation
% Filename: LE3_Task4_Rectangle.m
clear;
clc;
close all;

% Read the grayscale image without rescaling its intensities.
originalImage = double(imread('Rectangle.tif'));

% Rotate counterclockwise and retain the entire image.
rotationAngle = 45;
rotatedImage = imrotate( ...
    originalImage, rotationAngle, 'bilinear', 'loose');

% Compute centered Fourier transforms.
originalTransform = fftshift(fft2(originalImage));
rotatedTransform = fftshift(fft2(rotatedImage));

originalMagnitude = abs(originalTransform);
rotatedMagnitude = abs(rotatedTransform);

% Apply a common magnitude floor before taking log10.
magnitudeFloor = 1;

originalLogMagnitude = ...
    log10(max(originalMagnitude, magnitudeFloor));

rotatedLogMagnitude = ...
    log10(max(rotatedMagnitude, magnitudeFloor));

% Use common display limits for corresponding plots.
imageLimits = [0 255];

maximumMagnitude = max( ...
    max(originalMagnitude(:)), ...
    max(rotatedMagnitude(:)));

magnitudeLimits = [0 maximumMagnitude];
logLimits = [log10(magnitudeFloor) log10(maximumMagnitude)];

% Store images and spectra for consistent plotting.
imageSet = {originalImage, rotatedImage};

magnitudeSet = { ...
    originalMagnitude, rotatedMagnitude};

logMagnitudeSet = { ...
    originalLogMagnitude, rotatedLogMagnitude};

figureNames = { ...
    'LE3 Figure 4 A', ...
    'LE3 Figure 4 B'};

imageTitles = { ...
    'Original Rectangle', ...
    'Rectangle Rotated 45 Degrees'};

% Display each image with its linear and logarithmic spectra.
for imageIndex = 1:2

    currentImage = imageSet{imageIndex};
    currentMagnitude = magnitudeSet{imageIndex};
    currentLogMagnitude = logMagnitudeSet{imageIndex};

    [numberRows, numberColumns] = size(currentImage);

    % Frequency coordinates account for each image's dimensions.
    uFrequency = ...
        (-floor(numberRows/2):ceil(numberRows/2)-1) ...
        / numberRows;

    vFrequency = ...
        (-floor(numberColumns/2):ceil(numberColumns/2)-1) ...
        / numberColumns;

    figure( ...
        'Name', figureNames{imageIndex}, ...
        'NumberTitle', 'off', ...
        'Color', 'w', ...
        'Position', [50 100 1500 500]);

    subplot(1, 3, 1);
    imagesc(currentImage, imageLimits);

    formatImagePlot( ...
        imageTitles{imageIndex}, ...
        'Column (pixels)', ...
        'Row (pixels)');

    set(gca, 'YDir', 'reverse');

    subplot(1, 3, 2);
    imagesc(vFrequency, uFrequency, ...
        currentMagnitude, magnitudeLimits);

    formatImagePlot( ...
        'Centered Fourier Magnitude', ...
        'v (cycles/pixel)', ...
        'u (cycles/pixel)');

    set(gca, 'YDir', 'reverse');
    xticks(-0.5:0.25:0.5);
    yticks(-0.5:0.25:0.5);

    subplot(1, 3, 3);
    imagesc(vFrequency, uFrequency, ...
        currentLogMagnitude, logLimits);

    formatImagePlot( ...
        'log_{10} Magnitude (Floor = 1)', ...
        'v (cycles/pixel)', ...
        'u (cycles/pixel)');

    set(gca, 'YDir', 'reverse');
    xticks(-0.5:0.25:0.5);
    yticks(-0.5:0.25:0.5);

    drawnow;

end

% Print image dimensions and transform measurements.
[originalRows, originalColumns] = size(originalImage);
[rotatedRows, rotatedColumns] = size(rotatedImage);

fprintf('Original dimensions: %d rows x %d columns\n', ...
    originalRows, originalColumns);

fprintf('Rotated dimensions: %d rows x %d columns\n', ...
    rotatedRows, rotatedColumns);

fprintf('Rotation angle: %.1f degrees counterclockwise\n', ...
    rotationAngle);

fprintf('Rotation interpolation: bilinear\n');
fprintf('Rotation output: loose, with zero-filled background\n');

fprintf('\nOriginal intensity range: %.2f to %.2f\n', ...
    min(originalImage(:)), max(originalImage(:)));

fprintf('Rotated intensity range: %.2f to %.2f\n', ...
    min(rotatedImage(:)), max(rotatedImage(:)));

fprintf('\nOriginal maximum Fourier magnitude: %.6e\n', ...
    max(originalMagnitude(:)));

fprintf('Rotated maximum Fourier magnitude: %.6e\n', ...
    max(rotatedMagnitude(:)));

fprintf('Logarithmic display magnitude floor: %.1f\n', ...
    magnitudeFloor);

fprintf('\nOriginal frequency spacing: du = %.6f, dv = %.6f\n', ...
    1/originalRows, 1/originalColumns);

fprintf('Rotated frequency spacing: du = %.6f, dv = %.6f\n', ...
    1/rotatedRows, 1/rotatedColumns);