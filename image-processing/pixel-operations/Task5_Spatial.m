%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Changing Spatial Resolution
% Filename: LE1_Task5_Spatial.m
% Description: Reduce spatial sampling and save the approximately
%              300 dpi image for interpolation in Task 6.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
clc;
close all;

% Define sampling factors and display limits.
originalDpi = 1250;
reductionFactors = [1 2 4 8 16];
intensityLimits = [0 255];

% Load the original image.
originalImage = imread('Chronometer.tif');

assert(isequal(size(originalImage), [3692 2812]), ...
    'The supplied image should have 3692 rows and 2812 columns.');

figure('Color', 'w', 'Position', [50 50 1200 850]);

for index = 1:numel(reductionFactors)

    factor = reductionFactors(index);

    % Keep every nth row and column, without antialiasing filtering.
    reducedImage = originalImage(1:factor:end, 1:factor:end);

    % Calculate sampling density for the same physical field of view.
    currentDpi = originalDpi / factor;

    subplot(2, 3, index);
    imagesc(reducedImage, intensityLimits);

    if factor == 1
        formatImagePlot('Original: 1250 dpi');
    else
        formatImagePlot(sprintf('Factor %d: %g dpi', ...
            factor, currentDpi));
    end

    fprintf('Factor %2d | %7.3f dpi | %4d rows x %4d columns\n', ...
        factor, currentDpi, ...
        size(reducedImage, 1), size(reducedImage, 2));

    % Save the factor-of-four image for Task 6.
    if factor == 4
        chronometer300 = reducedImage;
        sourceDpi = currentDpi;

        imwrite(chronometer300, 'Chronometer_300dpi.tif', ...
            'Resolution', sourceDpi);

        save('Chronometer_300dpi.mat', ...
            'chronometer300', 'sourceDpi');
    end
end

fprintf('\nSaved Chronometer_300dpi.tif and Chronometer_300dpi.mat\n');