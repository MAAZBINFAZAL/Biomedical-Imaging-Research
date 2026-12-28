% Title: Two Dimensional Sinusoidal Images
% Filename: LE3_Task1_Sinusoids.m
% Author: Maaz Bin Fazal
% Course: EGR 532
% Instructor: Dr. Samhita Rhodes
% Date: September 23, 2026

clear;
clc;
close all;

% Define spatial sampling coordinates.
deltaX = 0.01;
deltaY = 0.01;

x = 0:deltaX:1.99;
y = 0:deltaY:1.99;

[X, Y] = meshgrid(x, y);

% Define frequency pairs for cases a through f.
frequencyPairs = [
    1  0
    3  0
    5  0
    4  1
    4  3
    4  5
    ];

caseLabels = {'a', 'b', 'c', 'd', 'e', 'f'};
signalImages = cell(6, 1);

figureHandle = figure( ...
    'Color', 'w', ...
    'Position', [50 50 1400 850]);

% Generate and display each sinusoidal image.
for caseIndex = 1:size(frequencyPairs, 1)

    u0 = frequencyPairs(caseIndex, 1);
    v0 = frequencyPairs(caseIndex, 2);

    signalImage = sin(2*pi*(u0*X + v0*Y));
    signalImages{caseIndex} = signalImage;

    subplot(2, 3, caseIndex);
    imagesc(x, y, signalImage, [-1 1]);

    formatImagePlot( ...
        sprintf('(%s) u_0 = %g, v_0 = %g', ...
        caseLabels{caseIndex}, u0, v0), ...
        'x (spatial units)', ...
        'y (spatial units)');

    set(gca, 'YDir', 'normal');
    xticks([0 0.5 1 1.5]);
    yticks([0 0.5 1 1.5]);

    fprintf(['Case %s: u0 = %g, v0 = %g | ' ...
        '%d rows x %d columns\n'], ...
        caseLabels{caseIndex}, u0, v0, ...
        size(signalImage, 1), size(signalImage, 2));

end

% Save the comparison figure.
drawnow;
exportgraphics(figureHandle, 'LE3_Figure_1.png', ...
    'Resolution', 300);

fprintf('\nSaved LE3_Figure_1.png\n');