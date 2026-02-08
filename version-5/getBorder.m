function border = getBorder(borderedGridSize)
    % Finds the border of the matrix as a 2xn 2D vector, given the bordered
    % grid size. Every row is a 2-pair coordinate, marking the (row, col)
    % of that border pixel.

    % Gets number of rows and columns.
    nRows = borderedGridSize(1);
    nCols = borderedGridSize(2);
    
    % Defines top and bottom borders.
    topBorder = [ones(nCols, 1), (1:nCols)'];
    bottomBorder = [nRows*ones(nCols, 1), (1:nCols)'];
    
    % Defines left and right borders (excluding corners already covered).
    leftBorder = [(2:nRows-1)', ones(nRows-2, 1)];
    rightBorder = [(2:nRows-1)', nCols*ones(nRows-2, 1)];
    
    % Vertically appending all borders.
    border = [topBorder; bottomBorder; leftBorder; rightBorder];
end