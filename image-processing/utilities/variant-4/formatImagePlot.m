function formatImagePlot(plotTitle, xLabelText, yLabelText, ...
    useGrayColormap, showColorbar)

% FORMATIMAGEPLOT
% Provides consistent formatting for EGR 432/532 image plots.
%
% Default use:
% formatImagePlot('Title', 'Pixel Column', 'Pixel Row')
%
% Optional use:
% formatImagePlot('Title', 'Pixel Column', 'Pixel Row', ...
%     useGrayColormap, showColorbar)

%% Default Settings

if nargin < 4
    useGrayColormap = true;
end

if nargin < 5
    showColorbar = true;
end


%% Figure Background

set(gcf, 'Color', 'w');


%% Axes Formatting

set(gca, ...
    'Color', 'w', ...
    'XColor', 'k', ...
    'YColor', 'k', ...
    'GridAlpha', 0.25, ...
    'FontSize', 10);

axis image;
grid on;


%% Grayscale Colormap

if useGrayColormap
    colormap(gca, gray(256));
end


%% Plot Labels

title(plotTitle, ...
    'Color', 'k', ...
    'FontWeight', 'bold', ...
    'FontSize', 11);

xlabel(xLabelText, 'Color', 'k');
ylabel(yLabelText, 'Color', 'k');


%% Colorbar

if showColorbar
    cb = colorbar;
    cb.Color = 'k';
end

end