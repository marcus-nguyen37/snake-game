function snake = moveSnake(snake, direction, apple)
    % Moves the snake in the current direction.

    head = snake(end, :);  % Current head position.
    newHead = head + direction;

    % Removes row 1 since it is the last part of the snake, so the pixel
    % there will turn black next frame. Appends new entry, so the pixel
    % there will turn green next frame. Together, this gives the illusion
    % the whole snake is moving.

    if ~isCollided(newHead, apple)  % If snake hasn't eaten apple.
        snake = [snake(2:end, :); newHead];
    else  % If snake ate apple.
        snake = [snake; newHead];  % Keeps the snake's tail, adding length.
    end
end