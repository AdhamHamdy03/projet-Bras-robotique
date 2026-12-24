function new_pos = limit(pos,val_min,val_max)
% LIMIT(POS,VAL_MIN,VAL_MAX) limite les valeurs de position dans le 
% vecteur POS entre une valeur minimale VAL_MIN et maximale VAL_MAX 
% autorisée par la geometrie du robot.

new_pos = zeros(1, length(pos)); % Initialisation du vecteur new_pos
for i = 1:length(pos)
    if pos(i) > val_max
        new_pos(i) = val_max;
    elseif pos(i) < val_min
        new_pos(i) = val_min;
    else
        new_pos(i) = pos(i);
    end
end
end