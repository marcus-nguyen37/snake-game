function gameLoop(borderedGridSize, delay, snake, apple, direction, fig)
    % The main loop that updates and redraws the game.

    % CURRENT_DIRECTION is made a global value for ease-of-access.
    global currentDirection;
    currentDirection = direction;

    % DIRECTION_LOCKED is a variable used to prevent rapid keyboard inputs,
    % preventing the snake from colliding with itself prematurely.
    global directionLocked;
    directionLocked = false;

    obstacles = [1, 1];  % Initially no obstacles

    % While the figure hasn't been closed yet.
    while isvalid(fig)
        % Delays between frames. Lower delays makes game faster, and vice
        % versa.
        pause(delay);

        % Resets direction lock back to false.
        directionLocked = false;

        % Updates snake's direction based on the latest keypress input.
        direction = currentDirection;

        % Moves the snake.
        snake = moveSnake(snake, direction, apple);

        % Defining the snake's head + body and the grid border for
        % collision checking.
        snakeHead = snake(end, :); 
        snakeBody = snake(1:end-1, :);
        border = getBorder(borderedGridSize);

        % Checking if snake collided with itself or border, aka game over.
        if isCollided(snakeHead, snakeBody) || isCollided(snakeHead, border) || isCollided(snakeHead, obstacles)
            disp('Game Over!');
            close(fig);
            return; 
        end

        % Checking if the apple was eaten.
        if isCollided(snakeHead, apple)
            % Spawn new apple.
            apple = spawnApple(borderedGridSize, snake, obstacles);

            % Triggers creating new obstacle due to apple being eaten.
            newObstacle = spawnObstacle(borderedGridSize, snake, apple);
            obstacles = [obstacles; newObstacle];  % Add new obstacle.
        end
        % Generates the grid.
        grid = generateGrid(borderedGridSize, snake, apple, obstacles);

        % Draws the game.
        drawGame(grid);
    end
end