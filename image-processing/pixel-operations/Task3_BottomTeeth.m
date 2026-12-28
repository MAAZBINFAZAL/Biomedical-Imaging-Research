%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title: Region of Interest - Bottom Three Teeth
% Filename: LE1_Task3_BottomTeeth.m
% Description: Create and apply a mask around the bottom three teeth.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;
clc;
close all;

% Define display limits and polygon vertices for the supplied image.
intensityLimits = [0 255];
roiColumns = [1 440 620 882 882 1];
roiRows = [345 345 265 265 674 674];

% Load the original dental image.
dentalImage = double(imread('Dental_Image.tif'));
[numberRows, numberColumns] = size(dentalImage);

assert(isequal(size(dentalImage), [674 882]), ...
    'These ROI coordinates require the supplied 674-by-882 image.');

% Create a coordinate grid and a binary polygon mask.
[columnGrid, rowGrid] = meshgrid(1:numberColumns, 1:numberRows);
bottomTeethMask = inpolygon(columnGrid, rowGrid, ...
    roiColumns, roiRows);

% Retain pixels inside the ROI and set all other pixels to zero.
bottomTeethImage = dentalImage .* double(bottomTeethMask);

% Display the original, the new mask, and the masked image.
figure('Color', 'w', 'Position', [100 100 1200 450]);

subplot(1, 3, 1);
imagesc(dentalImage, intensityLimits);
formatImagePlot('Original Image with ROI');

hold on;
plot([roiColumns roiColumns(1)], [roiRows roiRows(1)], ...
    'r-', 'LineWidth', 1.5);
hold off;

subplot(1, 3, 2);
imagesc(double(bottomTeethMask), [0 1]);
formatImagePlot('Bottom Three Teeth Mask');

subplot(1, 3, 3);
imagesc(bottomTeethImage, intensityLimits);
formatImagePlot('Bottom Three Teeth Retained');

% Save the new binary mask.
imwrite(bottomTeethMask, 'Bottom_Teeth_Mask.tif');

% Print image dimensions and the number of retained pixels.
fprintf('Image dimensions: %d rows x %d columns\n', ...
    numberRows, numberColumns);

fprintf('Pixels retained by ROI: %d\n', nnz(bottomTeethMask));