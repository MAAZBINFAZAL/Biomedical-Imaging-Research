function formatImagePlot(plotTitle, xLabelText, yLabelText)

set(gcf, 'Color', 'w');

set(gca, ...
    'Color', 'w', ...
    'XColor', 'k', ...
    'YColor', 'k', ...
    'GridAlpha', 0.25);

axis image;
colormap(gca, gray(256));
grid on;

title(plotTitle, 'Color', 'k', 'FontWeight', 'bold');
xlabel(xLabelText, 'Color', 'k');
ylabel(yLabelText, 'Color', 'k');

colorbarHandle = colorbar;
colorbarHandle.Color = 'k';

end