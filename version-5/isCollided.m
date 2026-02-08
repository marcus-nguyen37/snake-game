function result = isCollided(pixel, object)
    % Checks if the pixel (1x2 vector) has collided with the object (nx2).
    % If the 1x2 vector is in the 2xn, then it has collided.

    result = ismember(pixel, object, 'rows');
end
