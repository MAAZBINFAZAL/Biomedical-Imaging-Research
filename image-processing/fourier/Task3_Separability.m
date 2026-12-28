% Title: Separability of the Two-Dimensional Fourier Transform
% Filename: LE3_Task3_Separability.m
clear;
clc;
close all;

% Define sample indices and spatial coordinates.
M = 100;
N = 100;

deltaM = 0.01;
deltaN = 0.01;

m = (0:M-1).';
n = 0:N-1;

mCoordinates = m * deltaM;
nCoordinates = n * deltaN;

% Construct the signal from a column factor and a row factor.
mFactor = sin(8*pi*mCoordinates);
nFactor = cos(2*pi*nCoordinates);

f = mFactor * nFactor;

% Transform the factors and form their outer product.
factorTimer = tic;

Fx = fft(mFactor, [], 1);
Fy = fft(nFactor, [], 2);
F = Fx * Fy;

factorTime = toc(factorTimer);

% Apply successive 1D transforms to the full image.
rowColumnTimer = tic;

rowTransform = fft(f, [], 2);
FrowColumn = fft(rowTransform, [], 1);

rowColumnTime = toc(rowColumnTimer);

% Calculate the reference transform.
fftTimer = tic;

Fmat = fft2(f);

fftTime = toc(fftTimer);

% Compare complex transforms before shifting.
factorDifference = abs(F - Fmat);
maximumError = max(factorDifference(:));

factorRelativeError = ...
    norm(F - Fmat, 'fro') / norm(Fmat, 'fro');

rowColumnRelativeError = ...
    norm(FrowColumn - Fmat, 'fro') / norm(Fmat, 'fro');

tolerance = 1e-10;

% Generate centered frequency coordinates and magnitudes.
deltaU = 1/(M*deltaM);
deltaV = 1/(N*deltaN);

uFrequency = (-M/2:M/2-1)*deltaU;
vFrequency = (-N/2:N/2-1)*deltaV;

factorMagnitude = abs(fftshift(F));
fftMagnitude = abs(fftshift(Fmat));

magnitudeLimits = [0 max( ...
    max(factorMagnitude(:)), max(fftMagnitude(:)))];

% Check successive row/column FFTs on the Task 2 signal.
[mGrid, nGrid] = ndgrid(0:M-1, 0:N-1);

fB = sin(6*pi*(mGrid*deltaM)) ...
    + cos(2*pi*(nGrid*deltaN));

FBrow = fft(fB, [], 2);
FBrowColumn = fft(FBrow, [], 1);
FBmat = fft2(fB);

partBRelativeError = ...
    norm(FBrowColumn - FBmat, 'fro') / norm(FBmat, 'fro');

% Report dimensions, numerical agreement, and single-run timings.
fprintf('Image dimensions: %d rows x %d columns\n', M, N);

fprintf('Frequency spacing: du = %.2f, dv = %.2f\n', ...
    deltaU, deltaV);

fprintf('\nFactor FFTs and outer-product time: %.9f seconds\n', ...
    factorTime);

fprintf('Successive row/column FFT time: %.9f seconds\n', ...
    rowColumnTime);

fprintf('MATLAB fft2 time: %.9f seconds\n', fftTime);

fprintf('\nFactor method maximum absolute error: %.6e\n', ...
    maximumError);

fprintf('Factor method relative error: %.6e\n', ...
    factorRelativeError);

fprintf('Row/column method relative error: %.6e\n', ...
    rowColumnRelativeError);

fprintf('Factor method agrees within %.1e: %d (1 = yes)\n', ...
    tolerance, factorRelativeError < tolerance);

fprintf('Row/column method agrees within %.1e: %d (1 = yes)\n', ...
    tolerance, rowColumnRelativeError < tolerance);

fprintf('\nTask 2 row/column FFT relative error: %.6e\n', ...
    partBRelativeError);

fprintf('Task 2 row/column FFT agrees within %.1e: %d (1 = yes)\n', ...
    tolerance, partBRelativeError < tolerance);

% Display the signal and full spectra.
figure( ...
    'Name', 'LE3 Figure 3 A', ...
    'NumberTitle', 'off', ...
    'Color', 'w', ...
    'Position', [50 100 1500 500]);

subplot(1, 3, 1);
imagesc(nCoordinates, mCoordinates, f, [-1 1]);

formatImagePlot( ...
    'Original Product Signal', ...
    'n\Delta n (spatial units)', ...
    'm\Delta m (spatial units)');

set(gca, 'YDir', 'normal');

subplot(1, 3, 2);
imagesc(vFrequency, uFrequency, ...
    factorMagnitude, magnitudeLimits);

formatImagePlot( ...
    '1D Factor FFTs: Centered Magnitude', ...
    'v (cycles/spatial unit)', ...
    'u (cycles/spatial unit)');

set(gca, 'YDir', 'normal');

subplot(1, 3, 3);
imagesc(vFrequency, uFrequency, ...
    fftMagnitude, magnitudeLimits);

formatImagePlot( ...
    'MATLAB fft2: Centered Magnitude', ...
    'v (cycles/spatial unit)', ...
    'u (cycles/spatial unit)');

set(gca, 'YDir', 'normal');

drawnow;

% Display matching close-up views of the frequency peaks.
figure( ...
    'Name', 'LE3 Figure 3 B', ...
    'NumberTitle', 'off', ...
    'Color', 'w', ...
    'Position', [100 100 1100 500]);

spectra = {factorMagnitude, fftMagnitude};

plotTitles = { ...
    '1D Factor FFTs: Frequency Detail', ...
    'MATLAB fft2: Frequency Detail'};

for plotIndex = 1:2

    subplot(1, 2, plotIndex);

    imagesc(vFrequency, uFrequency, ...
        spectra{plotIndex}, magnitudeLimits);

    formatImagePlot( ...
        plotTitles{plotIndex}, ...
        'v (cycles/spatial unit)', ...
        'u (cycles/spatial unit)');

    set(gca, 'YDir', 'normal');

    xlim([-6 6]);
    ylim([-6 6]);

    xticks(-6:2:6);
    yticks(-6:2:6);

end

drawnow;