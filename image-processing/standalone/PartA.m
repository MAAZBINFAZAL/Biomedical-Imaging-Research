%% LE8 - Part A: Frequency-Domain Low-Pass Filters

clc;
clear;
close all;

%% 1. Load Image

I = imread('TestPattern.tif');

if size(I,3) == 3
    I = rgb2gray(I);
end

I = im2double(I);

[M,N] = size(I);

%% 2. Zero Padding

P = 2*M;
Q = 2*N;

f = zeros(P,Q);
f(1:M,1:N) = I;

%% 3. Centered Fourier Transform

[x,y] = ndgrid(0:P-1,0:Q-1);

centeringFactor = (-1).^(x+y);

F = fft2(f .* centeringFactor);

%% 4. Frequency Distance Matrix

[u,v] = ndgrid(0:P-1,0:Q-1);

D = sqrt((u-P/2).^2 + (v-Q/2).^2);

%% 5. Parameters

cutoffValues = [10 30 60 160 460];

n2 = 2;
n20 = 20;

numFilters = length(cutoffValues);

ILPF_images = cell(1,numFilters);
BLPF2_images = cell(1,numFilters);
BLPF20_images = cell(1,numFilters);
GLPF_images = cell(1,numFilters);

%% 6. Apply All Low-Pass Filters

for k = 1:numFilters

    D0 = cutoffValues(k);

    % Ideal Low-Pass Filter
    H_ILPF = double(D <= D0);

    % Butterworth Low-Pass Filter, order 2
    H_BLPF2 = 1 ./ (1 + (D./D0).^(2*n2));

    % Butterworth Low-Pass Filter, order 20
    H_BLPF20 = 1 ./ (1 + (D./D0).^(2*n20));

    % Gaussian Low-Pass Filter
    H_GLPF = exp(-(D.^2)/(2*D0^2));

    % ILPF
    G = H_ILPF .* F;
    g = real(ifft2(G));
    g = g .* centeringFactor;
    ILPF_images{k} = g(1:M,1:N);

    % BLPF order 2
    G = H_BLPF2 .* F;
    g = real(ifft2(G));
    g = g .* centeringFactor;
    BLPF2_images{k} = g(1:M,1:N);

    % BLPF order 20
    G = H_BLPF20 .* F;
    g = real(ifft2(G));
    g = g .* centeringFactor;
    BLPF20_images{k} = g(1:M,1:N);

    % GLPF
    G = H_GLPF .* F;
    g = real(ifft2(G));
    g = g .* centeringFactor;
    GLPF_images{k} = g(1:M,1:N);

end

%% 7. Ideal Low-Pass Filter Figure

figure('Color','w','Position',[100 100 1200 750]);

subplot(2,3,1);
imshow(I,[0 1]);
formatImagePlot('Original Image', ...
    'Pixel Column','Pixel Row',true,true);

for k = 1:numFilters

    subplot(2,3,k+1);

    imshow(ILPF_images{k},[0 1]);

    formatImagePlot( ...
        sprintf('ILPF: D0 = %d',cutoffValues(k)), ...
        'Pixel Column','Pixel Row',true,true);

end

sgtitle('Ideal Low-Pass Filter Comparison');

saveas(gcf,'LE8_PartA_ILPF_Comparison.png');

%% 8. Butterworth LPF - Order 2 Figure

figure('Color','w','Position',[100 100 1200 750]);

subplot(2,3,1);
imshow(I,[0 1]);
formatImagePlot('Original Image', ...
    'Pixel Column','Pixel Row',true,true);

for k = 1:numFilters

    subplot(2,3,k+1);

    imshow(BLPF2_images{k},[0 1]);

    formatImagePlot( ...
        sprintf('Butterworth LPF: D0 = %d',cutoffValues(k)), ...
        'Pixel Column','Pixel Row',true,true);

end

sgtitle('Butterworth Low-Pass Filter (Order 2)');

saveas(gcf,'LE8_PartA_Butterworth_Order2.png');

%% 9. Butterworth LPF - Order 20 Figure

figure('Color','w','Position',[100 100 1200 750]);

subplot(2,3,1);
imshow(I,[0 1]);
formatImagePlot('Original Image', ...
    'Pixel Column','Pixel Row',true,true);

for k = 1:numFilters

    subplot(2,3,k+1);

    imshow(BLPF20_images{k},[0 1]);

    formatImagePlot( ...
        sprintf('Butterworth LPF: D0 = %d',cutoffValues(k)), ...
        'Pixel Column','Pixel Row',true,true);

end

sgtitle('Butterworth Low-Pass Filter (Order 20)');

saveas(gcf,'LE8_PartA_Butterworth_Order20.png');

%% 10. Gaussian LPF Figure

figure('Color','w','Position',[100 100 1200 750]);

subplot(2,3,1);
imshow(I,[0 1]);
formatImagePlot('Original Image', ...
    'Pixel Column','Pixel Row',true,true);

for k = 1:numFilters

    subplot(2,3,k+1);

    imshow(GLPF_images{k},[0 1]);

    formatImagePlot( ...
        sprintf('Gaussian LPF: D0 = %d',cutoffValues(k)), ...
        'Pixel Column','Pixel Row',true,true);

end

sgtitle('Gaussian Low-Pass Filter Comparison');

saveas(gcf,'LE8_PartA_Gaussian_LPF.png');

%% 11. Save Results

save('LE8_PartA_LowPass_Results.mat', ...
    'I','cutoffValues','n2','n20', ...
    'ILPF_images','BLPF2_images', ...
    'BLPF20_images','GLPF_images');