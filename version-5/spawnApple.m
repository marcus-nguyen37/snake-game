function apple = spawnApple(borderedGridSize, snake, obstacles)
    % Finds a blank spot to define  a new apple that is not on the snake.

    while true
        row = randi([2, borderedGridSize(1) - 1]);  % Taking into account
        col = randi([2, borderedGridSize(2) - 1]);  % borders.
        newApple = [row, col];

        %  Checking that apple doesn't spawn on snake.
        if ~isCollided(newApple, snake) && ~isCollided(newApple, obstacles)
            apple = newApple;
            return;
        end
    end
end