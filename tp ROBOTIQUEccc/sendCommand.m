% Fonction d'envoi de commande pour un point d'interpolation
function sendCommand(point, mdl, rob, offset, idI, idC, idT)
    % Conversion en configurations (choix de la première solution)
    [configA, ~] = mdl.mod_geo_inv(point(1), point(2), point(3));
    % Commande des moteurs
    rob.setStepPosition(idT, angle2step(configA(3), offset));
    rob.setStepPosition(idC, angle2step(configA(2), offset));
    rob.setStepPosition(idI, angle2step(configA(1), offset));
    % Mise à jour et affichage de la configuration
    angles = [ step2angle(rob.getStepPosition(idI), offset), ...
               step2angle(rob.getStepPosition(idC), offset), ...
               step2angle(rob.getStepPosition(idT), offset) ];
    mdl.setAngularPosition(angles);
    mdl.plot(0, 'red', 1);
end