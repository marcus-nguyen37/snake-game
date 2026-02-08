function obstacle = spawnObstacle(borderedGridSize, snake, apple)
    gridSize = borderedGridSize - 2;

    while true
        nRows = gridSize(1);
        nCols = gridSize(2);
        randomRow = randi(nRows);
        randomCol = randi(nCols);
        obstacle = [randomRow, randomCol];

        % Shifts obstacle to account for border offset.
        obstacle = obstacle + 1;

        % Ensure it is not on apple or snake
        if any(ismember(snake, obstacle, 'rows')) || isequal(obstacle, apple)
            continue;
        end

        % Ensure not adjacent to snake head.
        head = snake(end, :);
        adjacentOffsets = [0 1; 0 -1; 1 0; -1 0];
        adjacentTiles = head + adjacentOffsets;

        if ismember(obstacle, adjacentTiles, 'rows')
            continue;
        end

        break;
    end
end