%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Intensity Transformations and Histograms - Part B
% Filename: Maaz_LE4_PartB.m
%
% Description:
% This script manually performs histogram equalization on four pollen
% images. The histogram, cumulative distribution function, equalization
% transformation, equalized image, and equalized histogram are calculated
% without using histeq() or adapthisteq().
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
close all;
clc;

%% Program Header

fprintf('====================================================\n');
fprintf('LE4 PART B - HISTOGRAM EQUALIZATION\n');
fprintf('====================================================\n');

%% Image Files

imageFiles = { ...
    'PollenLight.tif', ...
    'PollenDark.tif', ...
    'PollenLowContrast.tif', ...
    'PollenHighContrast.tif'};

imageLabels = { ...
    'Pollen Light', ...
    'Pollen Dark', ...
    'Pollen Low Contrast', ...
    'Pollen High Contrast'};

figureFiles = { ...
    'Maaz_LE4_Figure5_PollenLight_Histogram_Equalization.png', ...
    'Maaz_LE4_Figure6_PollenDark_Histogram_Equalization.png', ...
    'Maaz_LE4_Figure7_PollenLowContrast_Histogram_Equalization.png', ...
    'Maaz_LE4_Figure8_PollenHighContrast_Histogram_Equalization.png'};

L = 256;

%% Process Each Image

for imageNumber = 1:length(imageFiles)

    fprintf('\n----------------------------------------------------\n');
    fprintf('Processing %s\n', imageFiles{imageNumber});
    fprintf('----------------------------------------------------\n');

    %% Load Image

    originalImage = imread(imageFiles{imageNumber});

    % Convert to grayscale if necessary.
    if ndims(originalImage) == 3
        originalImage = rgb2gray(originalImage);
    end

    % Ensure an 8-bit image.
    originalImage = uint8(originalImage);

    [rows, columns] = size(originalImage);

    totalPixels = rows * columns;

    fprintf('Image loaded successfully.\n');
    fprintf('Image size: %d rows x %d columns\n', ...
        rows, columns);

    fprintf('Original intensity range: %d to %d\n', ...
        min(originalImage(:)), ...
        max(originalImage(:)));

    %% Original Histogram

    % Count the number of pixels at each intensity level.
    originalHistogram = imhist(originalImage, L);

    intensityLevels = (0:L-1)';

    %% Normalized Histogram

    originalPDF = originalHistogram / totalPixels;

    %% Cumulative Distribution Function

    originalCDF = cumsum(originalPDF);

    %% Histogram Equalization Transformation

    transformation = round((L - 1) * originalCDF);

    %% Apply Transformation to Every Pixel

    equalizedImage = uint8( ...
        transformation(double(originalImage) + 1));

    fprintf('Manual histogram equalization completed.\n');

    %% Equalized Histogram

    equalizedHistogram = imhist(equalizedImage, L);

    equalizedPDF = equalizedHistogram / totalPixels;

    %% Image Statistics

    originalMean = mean(double(originalImage(:)));
    equalizedMean = mean(double(equalizedImage(:)));

    originalStd = std(double(originalImage(:)));
    equalizedStd = std(double(equalizedImage(:)));

    originalOccupiedBins = nnz(originalHistogram);
    equalizedOccupiedBins = nnz(equalizedHistogram);

    %% Create Figure

    figure('Color', 'w', ...
        'Position', [40 50 1500 850]);

    tiledlayout(2,3, ...
        'TileSpacing', 'compact', ...
        'Padding', 'compact');

    %% Original Image

    nexttile;

    imshow(originalImage);

    formatImagePlot( ...
        sprintf('Original %s', imageLabels{imageNumber}), ...
        'Pixel Column', ...
        'Pixel Row');

    caxis([0 255]);

    %% Original Histogram

    nexttile;

    bar(intensityLevels, originalHistogram, ...
        1, ...
        'EdgeColor', 'none');

    set(gca, ...
        'Color', 'w', ...
        'XColor', 'k', ...
        'YColor', 'k', ...
        'GridAlpha', 0.25);

    grid on;

    xlim([0 255]);

    xlabel('Intensity Level, r_k');
    ylabel('Number of Pixels, n_k');

    title('Original Histogram', ...
        'FontWeight', 'bold');

    %% Equalized Image

    nexttile;

    imshow(equalizedImage);

    formatImagePlot( ...
        sprintf('Equalized %s', imageLabels{imageNumber}), ...
        'Pixel Column', ...
        'Pixel Row');

    caxis([0 255]);

    %% Equalized Histogram

    nexttile;

    bar(intensityLevels, equalizedHistogram, ...
        1, ...
        'EdgeColor', 'none');

    set(gca, ...
        'Color', 'w', ...
        'XColor', 'k', ...
        'YColor', 'k', ...
        'GridAlpha', 0.25);

    grid on;

    xlim([0 255]);

    xlabel('Equalized Intensity Level, s_k');
    ylabel('Number of Pixels');

    title('Equalized Histogram', ...
        'FontWeight', 'bold');

    %% Transformation Function

    nexttile;

    plot(intensityLevels, transformation, ...
        'LineWidth', 1.8);

    set(gca, ...
        'Color', 'w', ...
        'XColor', 'k', ...
        'YColor', 'k', ...
        'GridAlpha', 0.25);

    grid on;

    xlim([0 255]);
    ylim([0 255]);

    xlabel('Input Intensity, r_k');
    ylabel('Output Intensity, s_k');

    title('Histogram Equalization T(r_k)', ...
        'FontWeight', 'bold');

    %% Normalized Histogram Comparison

    nexttile;

    plot(intensityLevels, originalPDF, ...
        'LineWidth', 1.3);

    hold on;

    plot(intensityLevels, equalizedPDF, ...
        'LineWidth', 1.3);

    hold off;

    set(gca, ...
        'Color', 'w', ...
        'XColor', 'k', ...
        'YColor', 'k', ...
        'GridAlpha', 0.25);

    grid on;

    xlim([0 255]);

    xlabel('Intensity Level');
    ylabel('Probability');

    title('Normalized Histogram Comparison', ...
        'FontWeight', 'bold');

    legend('Original', 'Equalized', ...
        'Location', 'best');

    %% Overall Title

    sgtitle( ...
        sprintf('Part B: %s - Manual Histogram Equalization', ...
        imageLabels{imageNumber}), ...
        'FontWeight', 'bold', ...
        'FontSize', 14);

    %% Save Figure

    exportgraphics(gcf, ...
        figureFiles{imageNumber}, ...
        'Resolution', 300);

    %% Command Window Results

    fprintf('\n---------------- RESULTS ----------------\n');

    fprintf('Image: %s\n', imageFiles{imageNumber});

    fprintf('Image size: %d rows x %d columns\n', ...
        rows, columns);

    fprintf('Total number of pixels: %d\n', ...
        totalPixels);

    fprintf('\nOriginal image:\n');

    fprintf('Intensity range: %d to %d\n', ...
        min(originalImage(:)), ...
        max(originalImage(:)));

    fprintf('Mean intensity: %.4f\n', ...
        originalMean);

    fprintf('Standard deviation: %.4f\n', ...
        originalStd);

    fprintf('Occupied histogram bins: %d\n', ...
        originalOccupiedBins);

    fprintf('\nEqualized image:\n');

    fprintf('Intensity range: %d to %d\n', ...
        min(equalizedImage(:)), ...
        max(equalizedImage(:)));

    fprintf('Mean intensity: %.4f\n', ...
        equalizedMean);

    fprintf('Standard deviation: %.4f\n', ...
        equalizedStd);

    fprintf('Occupied histogram bins: %d\n', ...
        equalizedOccupiedBins);

    fprintf('\nTransformation function:\n');

    fprintf('Minimum T(r): %d\n', ...
        min(transformation));

    fprintf('Maximum T(r): %d\n', ...
        max(transformation));

    fprintf('\nFigure saved as:\n%s\n', ...
        figureFiles{imageNumber});

end

