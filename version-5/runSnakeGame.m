function runSnakeGame()
    % Main function to run the Snake Game.

    % Initialises the game's variables and objects.
    [borderedGridSize, delay, snake, apple, direction] = initialiseSnakeGame(); 

    % Sets up figure with settings and keyboard input responsiveness.
    % All setting options are found at:
    % https://au.mathworks.com/help/matlab/ref/matlab.ui.figure-properties.html
    fig = figure('Name', 'Snake', 'NumberTitle', 'off', ...
        'WindowKeyPressFcn', @keyPressed, ...
        'WindowState', 'fullscreen', 'Color', [0 0 0], ...
        'MenuBar', 'none', 'Toolbar', 'none', 'Resize', 'off');
    
    % Starts the game loop.
    gameLoop(borderedGridSize, delay, snake, apple, direction, fig);
end