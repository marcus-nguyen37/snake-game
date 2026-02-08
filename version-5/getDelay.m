function delay = getDelay()
    % Gets the user input for the difficulty (delay between frames) with
    % validation.

    prompt = sprintf(['Please input the difficulty you want:' ...
        '\n[E] - Easy' ...
        '\n[M] - Medium' ...
        '\n[H] - Hard' ...
        '\n>>> ']);

    isValidInput = false;
    while ~isValidInput
        difficulty = upper(input(prompt, 's'));
        switch difficulty
            case 'E'
                delay = 0.3;
                isValidInput = true;
            case 'M'
                delay = 0.15;
                isValidInput = true;
            case 'H'
                delay = 0.1;
                isValidInput = true;
            otherwise
                fprintf('\nPlease enter a valid letter.\n\n');
        end
    end
end