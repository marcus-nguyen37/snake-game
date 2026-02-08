function gridSize = getGridSize()
    % Gets the user input for the playable grid size with validation.
    
    MIN_ROWS = 1;  % Minimum of 1 to account for snake and apple's width.
    MIN_COLS = 4;  % Minimum of 4 to account for snake and apple's lengths.
    MAX_SIZE = 1000;  % Arbitrary. Can be changed.

    disp('Please input the size of the playable grid.');
    rowsPrompt = sprintf('Enter the number of rows (%d-%d): ', ...
                         MIN_ROWS, MAX_SIZE);
    colsPrompt = sprintf('Enter the number of columns (%d-%d): ', ...
                         MIN_COLS, MAX_SIZE);

    isValidInput = false;
    while ~isValidInput
        rows = str2double(input(rowsPrompt, 's'));
        cols = str2double(input(colsPrompt, 's'));

        if isNumber(rows) && isNumber(cols) && isInteger(rows) && ...
            isInteger(cols)  % If inputs are integers.
            if isInRange(rows, MIN_ROWS, MAX_SIZE) && ...
                isInRange(cols, MIN_COLS, MAX_SIZE)  % If in range.
                isValidInput = true;
            else
                if ~isInRange(rows, MIN_ROWS, MAX_SIZE)
                    fprintf(['\nPlease ensure the number of rows is ' ...
                        'between %d and %d.\n\n'], MIN_ROWS, MAX_SIZE);
                end
                if ~isInRange(cols, MIN_COLS, MAX_SIZE)
                    fprintf(['\nPlease ensure the number of columns is' ...
                        ' between %d and %d.\n\n'], MIN_COLS, MAX_SIZE);
                end
            end
        else
            fprintf('\nPlease enter all numbers as integers.\n\n');
        end
    end
    
    gridSize = [rows, cols];
end