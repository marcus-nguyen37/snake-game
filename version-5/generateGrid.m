function grid = generateGrid(borderedGridSize, snake, apple, obstacles)
    % Generates the current game grid, represented as a matrix.

    % Creates a blank grid with a border wrapping around of 1 pixel width.
    % Blank spaces = 0 in matrix.
    grid = zeros(borderedGridSize);
    
    % Sets the border cells. Borders = 1 in matrix.
    grid(1, :) = 1;  % Top
    grid(end, :) = 1;  % Bottom
    grid(:, 1) = 1;  % Left
    grid(:, end) = 1;  % Right

    % Sets the obstacle cells. Obstacles = 1 in matrix.
    for i = 1:height(obstacles)
        grid(obstacles(i,1), obstacles(i,2)) = 1;
    end
    
    % Sets the snake cells. Snake cells = 2 in matrix.
    for i = 1:height(snake)
        grid(snake(i,1), snake(i,2)) = 2;
    end

    % Sets the apple cell. Apple cell = 3 in matrix.
    grid(apple(1), apple(2)) = 3;
end