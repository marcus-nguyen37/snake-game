function drawGame(grid)
    % Draws the game grid with the corresponding colours to each object.
    imagesc(grid);

    % Sets a colour map, passing in colours in RGB format.
    % This results in the grid having different colours depending on the
    % grid element's value (0 = blank space = black, ...)
    colormap([0 0 0; 1 1 1; 0 1 0; 1 0 0]); % 0=black, 1=white, 2...

    axis off;  % Disables axis labels.
    set(gca, 'Position', [0, 0, 1, 1]);  % No internal margins by the axes.
    daspect([1 1 1]);  % Ensures aspect ratio is kept (pixels are square).
end