function formatImagePlot(plotTitle)
% Apply consistent formatting to the current image axes.

axis image;
colormap(gca, gray(256));
grid on;

title(plotTitle, 'Color', 'k');
xlabel('Column (pixels)', 'Color', 'k');
ylabel('Row (pixels)', 'Color', 'k');

set(gca, 'XColor', 'k', 'YColor', 'k');

colorbarHandle = colorbar;
colorbarHandle.Color = 'k';

end