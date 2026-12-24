function traj = linspaceVec(p1, p2, N)
% Interpole ligne droite entre 2 poses (x, y, theta)
x = linspace(p1(1), p2(1), N);
y = linspace(p1(2), p2(2), N);
theta = linspace(p1(3), p2(3), N);
traj = [x; y; theta];
end