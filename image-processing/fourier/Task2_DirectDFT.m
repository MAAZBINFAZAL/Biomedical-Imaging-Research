% Title: Direct Two-Dimensional DFT and FFT Comparison
% Filename: LE3_Task2_DirectDFT.m

clear;
clc;
close all;

% Define sample indices and physical coordinates.
M = 100;
N = 100;

deltaM = 0.01;
deltaN = 0.01;

m = 0:M-1;
n = 0:N-1;

mCoordinates = m * deltaM;
nCoordinates = n * deltaN;

[mGrid, nGrid] = ndgrid(m, n);

% Rows correspond to m; columns correspond to n.
f = sin(6*pi*(mGrid*deltaM)) ...
    + cos(2*pi*(nGrid*deltaN));

% Calculate the DFT directly from the double-summation formula.
fprintf('Calculating the direct 2D DFT...\n');

directTimer = tic;

F = complex(zeros(M, N));

for u = 0:M-1
    for v = 0:N-1

        kernel = exp(-1i*2*pi* ...
            (u*mGrid/M + v*nGrid/N));

        weightedSamples = f .* kernel;

        F(u+1, v+1) = sum(weightedSamples(:));

    end
end

directTime = toc(directTimer);

% Calculate the same transform using MATLAB fft2.
fftTimer = tic;
Fmat = fft2(f);
fftTime = toc(fftTimer);

% Compare the complex transforms before shifting.
absoluteError = abs(F - Fmat);
maximumError = max(absoluteError(:));
relativeError = norm(F - Fmat, 'fro') / norm(Fmat, 'fro');

tolerance = 1e-10;
transformsAgree = relativeError < tolerance;

% Center zero frequency and calculate magnitude spectra.
directMagnitude = abs(fftshift(F));
fftMagnitude = abs(fftshift(Fmat));

deltaU = 1/(M*deltaM);
deltaV = 1/(N*deltaN);

uFrequency = (-M/2:M/2-1)*deltaU;
vFrequency = (-N/2:N/2-1)*deltaV;

magnitudeLimits = [0 max( ...
    max(directMagnitude(:)), max(fftMagnitude(:)))];

% Display the original signal and full centered spectra.
figureA = figure( ...
    'Color', 'w', ...
    'Position', [50 100 1500 500]);

subplot(1, 3, 1);
imagesc(nCoordinates, mCoordinates, f, [-2 2]);
formatImagePlot( ...
    'Original Sampled Signal', ...
    'n\Delta n (spatial units)', ...
    'm\Delta m (spatial units)');
set(gca, 'YDir', 'normal');

subplot(1, 3, 2);
imagesc(vFrequency, uFrequency, ...
    directMagnitude, magnitudeLimits);
formatImagePlot( ...
    'Direct DFT: Centered Magnitude', ...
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
exportgraphics(figureA, 'LE3_Figure_2_A.png', ...
    'Resolution', 300);

% Display a closer view of the low-frequency peaks.
figureB = figure( ...
    'Color', 'w', ...
    'Position', [100 100 1100 500]);

subplot(1, 2, 1);
imagesc(vFrequency, uFrequency, ...
    directMagnitude, magnitudeLimits);
formatImagePlot( ...
    'Direct DFT: Frequency Detail', ...
    'v (cycles/spatial unit)', ...
    'u (cycles/spatial unit)');
set(gca, 'YDir', 'normal');
xlim([-5 5]);
ylim([-5 5]);
xticks(-5:1:5);
yticks(-5:1:5);

subplot(1, 2, 2);
imagesc(vFrequency, uFrequency, ...
    fftMagnitude, magnitudeLimits);
formatImagePlot( ...
    'MATLAB fft2: Frequency Detail', ...
    'v (cycles/spatial unit)', ...
    'u (cycles/spatial unit)');
set(gca, 'YDir', 'normal');
xlim([-5 5]);
ylim([-5 5]);
xticks(-5:1:5);
yticks(-5:1:5);

drawnow;
exportgraphics(figureB, 'LE3_Figure_2_B.png', ...
    'Resolution', 300);

% Print dimensions, numerical agreement, and measured times.
fprintf('\nImage dimensions: %d rows x %d columns\n', M, N);
fprintf('Frequency spacing: du = %.2f, dv = %.2f\n', ...
    deltaU, deltaV);

fprintf('Direct DFT time: %.6f seconds\n', directTime);
fprintf('MATLAB fft2 time: %.9f seconds\n', fftTime);
fprintf('Measured speed ratio (DFT / fft2): %.2f\n', ...
    directTime/fftTime);

fprintf('Maximum absolute error: %.6e\n', maximumError);
fprintf('Relative Frobenius error: %.6e\n', relativeError);
fprintf('Agreement within tolerance %.1e: %d (1 = yes)\n', ...
    tolerance, transformsAgree);

fprintf('\nSaved LE3_Figure_2_A.png\n');
fprintf('Saved LE3_Figure_2_B.png\n');