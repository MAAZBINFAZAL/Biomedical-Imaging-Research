function formatImagePlot(plotTitle, xLabelText, yLabelText)
% Apply consistent formatting to image and 2D signal plots.

set(gcf, 'Color', 'w');
set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k');

axis image;
colormap(gca, gray(256));
grid on;

title(plotTitle, 'Color', 'k');
xlabel(xLabelText, 'Color', 'k');
ylabel(yLabelText, 'Color', 'k');

colorbarHandle = colorbar;
colorbarHandle.Color = 'k';

end