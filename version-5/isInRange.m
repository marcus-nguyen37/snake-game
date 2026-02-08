function result = isInRange(number, minimum, maximum)
    % Checks whether number is in specified range (inclusive).

    result = (number >= minimum) && (number <= maximum);
end