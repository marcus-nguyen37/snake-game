function result = isNumber(doubleValue)
    % Checks whether value from str2double is a number. If the string
    % couldn't be converted, it will be a NaN value.
    % Reference: https://www.mathworks.com/help/matlab/ref/str2double.html

    result = ~isnan(doubleValue);
end