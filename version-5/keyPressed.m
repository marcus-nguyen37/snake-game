function keyPressed(~, event)
    % Updates the global direction variable based on key press,
    % with logic to prevent reversing direction.

    global currentDirection;
    global directionLocked;

    % Defines the possible directions as constants, for easier readability.
    UP = [-1, 0];
    DOWN = [1, 0];
    LEFT = [0, -1];
    RIGHT = [0, 1];

    % Checking and setting CURRENT_DIRECTION as new direction.
    % Making sure that if snake is already going in a direction, the
    % opposite direction can't be updated with (since snake would instantly
    % die if so). 
    if ~directionLocked
        switch event.Key
            case 'uparrow'
                if ~isequal(currentDirection, DOWN)
                    currentDirection = UP;
                end
            case 'downarrow'
                if ~isequal(currentDirection, UP)
                    currentDirection = DOWN;
                end
            case 'leftarrow'
                if ~isequal(currentDirection, RIGHT)
                    currentDirection = LEFT;
                end
            case 'rightarrow'
                if ~isequal(currentDirection, LEFT)
                    currentDirection = RIGHT;
                end
        end
        directionLocked = true;
    end
end