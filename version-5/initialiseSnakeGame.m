function [borderedGridSize, delay, snake, apple, direction] = initialiseSnakeGame()
    % Initialises the variables' and objects' data needed for the game.

    % Implicit minimum grid size: [1, 4] based on snake and apple position.
    borderedGridSize = getGridSize() + 2;  % +2 for 1px border each side.
    gridMiddleRow = ceil(borderedGridSize(1) / 2);

    % Gets delay between frames from user-chosen difficulty.
    delay = getDelay();

    % Hard-defines the snake's position: at the middle row, 3 pixels long.
    snake = [gridMiddleRow 2; gridMiddleRow 3; gridMiddleRow 4];

    % Hard-defines the apple's position: at the middle row, last column.
    apple = [gridMiddleRow borderedGridSize(2)-1];  % -1 for border.

    % Snake is initially moving right.
    direction = [0, 1];
end