%% EGR 432/532 - Biomedical Imaging and Image Processing
% Learning Exercise #7 - Edge Detection
% Part C: Detecting Diagonal Edges
%
% Name: Maaz Bin Fazal
% Instructor: Dr. Samhita Rhodes
%
% Description:
% This script smooths Building.tif using a 5 x 5 averaging filter,
% then applies the two diagonal Sobel-type masks provided in the
% Learning Exercise to emphasize edges oriented near +45 and -45
% degrees. The corresponding gradient magnitude and angle images
% are then calculated and displayed.
%
% The completed figure is automatically saved in the same folder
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


%% Load Image

imagePath = fullfile(projectFolder, 'Building.tif');

I = imread(imagePath);

if size(I,3) == 3
    I = rgb2gray(I);
end

I = double(I);


%% Apply 5 x 5 Averaging Filter

avgFilter = ones(5,5) / 25;

Ismooth = imfilter(I, avgFilter, 'replicate', 'corr');


%% Diagonal Edge Masks
% Exact diagonal masks shown in Learning Exercise #7.

h45 = [ 0  1  2;
       -1  0  1;
       -2 -1  0];

hNeg45 = [-2 -1  0;
          -1  0  1;
           0  1  2];


%% Apply Diagonal Masks

g45 = imfilter(Ismooth, h45, 'replicate', 'corr');

gNeg45 = imfilter(Ismooth, hNeg45, 'replicate', 'corr');


%% Compute Diagonal Gradient Magnitude

Mdiag = abs(g45) + abs(gNeg45);


%% Compute Diagonal Gradient Angle

alphaDiag = atan2(gNeg45, g45);

alphaDiagDeg = rad2deg(alphaDiag);


%% Command Window Output

fprintf('\nLE7 - Part C: Detecting Diagonal Edges\n');
fprintf('---------------------------------------------\n');

fprintf('Image size: %d rows x %d columns\n', ...
    size(I,1), size(I,2));

fprintf('Smoothed intensity range: %.2f to %.2f\n', ...
    min(Ismooth(:)), max(Ismooth(:)));

fprintf('+45 degree response range: %.2f to %.2f\n', ...
    min(g45(:)), max(g45(:)));

fprintf('-45 degree response range: %.2f to %.2f\n', ...
    min(gNeg45(:)), max(gNeg45(:)));

fprintf('Maximum diagonal gradient magnitude: %.2f\n', ...
    max(Mdiag(:)));

fprintf('Diagonal gradient angle range: %.2f to %.2f degrees\n', ...
    min(alphaDiagDeg(:)), max(alphaDiagDeg(:)));


%% Create Figure

fig = figure( ...
    'Color', 'w', ...
    'Name', 'LE7 Part C - Detecting Diagonal Edges', ...
    'Position', [50 50 1500 900]);


%% Tiled Layout

t = tiledlayout(fig, 2, 3, ...
    'TileSpacing', 'loose', ...
    'Padding', 'loose');

t.OuterPosition = [0.03 0.03 0.94 0.87];


%% Original Image

nexttile;

imagesc(I);

formatImagePlot( ...
    'Original Building Image', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% Smoothed Image

nexttile;

imagesc(Ismooth);

formatImagePlot( ...
    '5 x 5 Smoothed Building Image', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% +45 Degree Response

nexttile;

imagesc(g45);

formatImagePlot( ...
    '+45 Degree Diagonal Response', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% -45 Degree Response

nexttile;

imagesc(gNeg45);

formatImagePlot( ...
    '-45 Degree Diagonal Response', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% Diagonal Gradient Magnitude

nexttile;

imagesc(Mdiag);

formatImagePlot( ...
    'Diagonal Gradient Magnitude', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% Diagonal Gradient Angle

nexttile;

imagesc(alphaDiagDeg);

formatImagePlot( ...
    'Diagonal Gradient Angle (degrees)', ...
    'Pixel Column', ...
    'Pixel Row', ...
    true, true);


%% Overall Figure Title

annotation(fig, ...
    'textbox', ...
    [0.10 0.925 0.80 0.055], ...
    'String', ...
    'Learning Exercise #7 - Part C: Detecting Diagonal Edges', ...
    'HorizontalAlignment', 'center', ...
    'VerticalAlignment', 'middle', ...
    'FontSize', 17, ...
    'FontWeight', 'bold', ...
    'EdgeColor', 'none');


%% Finish Rendering

drawnow;


%% Save Figure

outputFile = fullfile( ...
    projectFolder, ...
    'LE7_PartC_Diagonal_Edges.png');

exportgraphics(fig, ...
    outputFile, ...
    'Resolution', 300);

fprintf('\nFigure successfully saved as:\n%s\n', outputFile);