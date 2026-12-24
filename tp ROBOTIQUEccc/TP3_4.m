clear all;
clc;

% Paramètres de la communications série
PORT = 15;       % A modifier avec le n° du port COM utilisé

% 2.1 Prise en main du contrôle des moteurs
% =========================================================================
ID = [1,2,3];                                 % ID du moteur 
maquette = robot('real',PORT,1000000);  % Connexion aux moteurs

%
modele = robot ('model' , [ 0.07,0.07 ,0.065 ]);
modele.plot(0,'red',0);
offset=512;
title=['modèle du robot réel']
hold on ;

%%

q=[pi/4,pi/8,-pi/2];
new_pos=limit(q,-1.3499,1.4522);
modele.setAngularPosition(q)

TH=mod_geo_dir_etu(modele);
theta=inv_rotation_Z_etu(TH);
x = TH(1, 4);  
y = TH(2, 4);
thetha=0
q100=q/100
N=100

for i=1:N 
    
    thetha=thetha+ q100;
    modele.setAngularPosition(thetha)
    modele.plot(0,'red',0)
    
    pause(0.01)
end 


p = angle2step(q,512);

maquette.setStepPosition(ID,p);
vit=[50,50,50]
for i=1:length(vit)
    
 pos=[];
 temps=[];
    maquette.setSpeed(ID,vit)
    maquette.setStepPosition(ID,[512,512,512]); % pos init;
    pause(5);
    maquette.setStepPosition(ID,p); % pos finale;
    tic; % t0
    while maquette.isMoving(ID) == 1;
        current_pos=maquette.getStepPosition(ID);
        pos=[pos,current_pos];
        temps=[temps,toc];
       

     end
     figure(1)
     hold on
     plot(temps,pos);
     


end

%%
% Pose cible 
x_c = 0.1; y_c = 0.1; theta_c = pi/4;

% mod_geo_inv pour obtenir deux solutions
[q_sol1, q_sol2] = modele.mod_geo_inv(x_c, y_c, theta_c);

% Récupérer la configuration articulaire actuelle pour assurer la continuité
q_prev = modele.getAngularPosition();

% Choix de la solution la plus proche de la config. courante
if norm(q_sol1 - q_prev) < norm(q_sol2 - q_prev)
    q_cible = q_sol1;
else
    q_cible = q_sol2;
end
% butée mecanique
q_cible = limit(q_cible,-1.3499,1.4522);

offsets = [512, 500, 510]

pos_q1=angle2step(q_sol1,offsets)
pos_q2=angle2step(q_sol2,offsets)

pos_q1 = limit(pos_q1,-1.3499,1.4522)

% % Conversion de chaque angle en consigne de pas moteur
% pos_cmd = zeros(1,3);
% for j = 1:3
%     pos_cmd(j) = angle2step(q_cible(j), offsets(j));
%     pos_cmd(j) = limit(pos_cmd(j), step_min(j), step_max(j));
% end

%% 



%% 2.6
clear all;
clc;

% Paramètres de la communications série
PORT = 15;       % A modifier avec le n° du port COM utilisé


% =========================================================================
ID = [1,2,3];                                 % ID du moteur 
maquette = robot('real',PORT,1000000);  % Connexion aux moteurs

modele = robot('model', [0.07, 0.07, 0.07]);
modele.setAngularPosition([pi/2, -pi/2, -pi/2]);  % Position initiale
modele.plot(0, 'red', 0);

hold on;
maquette.setStepPosition(ID,[512,512,512]); % pos init;
pause(4);
% Initialisation des variables
q = [pi/2, -pi/2, -pi/2];  % Angles initiaux
N = 50;  % Nombre de pas pour la simulation
q100 = q / N;  % Incréments d'angle
thetha = zeros(1, length(q));  % Initialisation de theta

figure;

axis equal
xlabel('X');
ylabel('Y');
zlabel('Z');
hold on;
grid on;


for i = 1:N
    thetha = thetha + q100;
   
   
    modele.setAngularPosition(thetha);
    
    modele.plot(0, 'red', 1); 

    
    p = angle2step(thetha, 512);
    maquette.setStepPosition(ID, p);

   
    pause(0.005);

   
    current_pos = maquette.getStepPosition(ID);
    disp(['Temps: ', num2str(i*0.005), ' s, Position des moteurs: ', mat2str(current_pos)]);
end

hold off;


%%
%%partie 3
% ----------------------
% Paramètres du robot
% ----------------------
n = 50; % Nombre de points d'interpolation
offset = [512 512 512]; % Offset moteur
ID = [1 2 3]; % Identifiants des moteurs

x0 = 0.2; y0 = 0.1; theta0 = 0;
xf = -0.2; yf = 0.6; thetaf = 2*pi/3;
maquette.setStepPosition(ID,[512,512,512]); % pos init;
pause(4);

x_traj = linspace(x0, xf, n);
y_traj = linspace(y0, yf, n);
theta_traj = linspace(theta0, thetaf, n);

% ----------------------
% Initialisation
% ----------------------
Q = zeros(3, n); % Trajectoire articulaire
traj_reelle = zeros(2, n);
traj_cible = [x_traj; y_traj];

% ----------------------
% Génération de la trajectoire
% ----------------------
for i = 1:n
    % Calcul des 2 solutions du modèle inverse
    [q1, q2] = modele.mod_geo_inv(x_traj(i), y_traj(i), theta_traj(i));
    
    
    if i == 1
        Q(:,i) = q1;
    else
        d1 = norm(q1 - Q(:,i-1));
        d2 = norm(q2 - Q(:,i-1));
        if d1<d2
            Q(:,i)=q1
        else
             Q(:,i)=q2
        end
    end
end

% ----------------------
% Animation du modèle
% ----------------------
figure;
for i = 1:n
    modele.setAngularPosition(Q(:,i));
    modele.plot(0, 'red', 1);
    pause(0.05);
    p=angle2step(Q(:,i),offset);
    p=limit(p,0,1023);
    maquette.setStepPosition(ID,p)
    pause(0.4)
end




    




%%

%%
%% Configuration de base

% Initialisation du modèle du robot et de la 
modele = robot('model', [0.07, 0.07, 0.07]);  %dimension bras robot
maquette = robot('real', 15, 1000000);             
offset = 512;                                   

P1 = [0.16,  0.09, 0];
P2 = [0.16, -0.03, 0];
P3 = [0.20, -0.03, 0];


vit=[150,150,150];
for k=1:3
    maquette.setSpeed(ID(k), vit(k));
end




pause(2); 


for i = 1:N
    
    pt = P1 + (P2 - P1) * (i/N);
   
    [q, ~] = modele.mod_geo_inv(pt(1), pt(2), pt(3));
   
    
    for j = 1:length(ID)
        maquette.setStepPosition(ID(j), angle2step(q(j), offset));
    end
   
   
    angles = [ step2angle(maquette.getStepPosition(ID(1)), offset), 
               step2angle(maquette.getStepPosition(ID(2)), offset), 
               step2angle(maquette.getStepPosition(ID(3)), offset) ];
    modele.setAngularPosition(angles);
    modele.plot(0, 'red', 1);
   
   
    while any([maquette.isMoving(ID(1)), maquette.isMoving(ID(2)), maquette.isMoving(ID(3))])
        pause(0.1);
    end
end


for i = 1:N
    pt = P2 + (P3 - P2) * (i/N);
    [q, ~] = modele.mod_geo_inv(pt(1), pt(2), pt(3));
    for j = 1:length(ID)
        maquette.setStepPosition(ID(j), angle2step(q(j), offset));
    end
    angles = [ step2angle(maquette.getStepPosition(ID(1)), offset), 
               step2angle(maquette.getStepPosition(ID(2)), offset), 
               step2angle(maquette.getStepPosition(ID(3)), offset) ];
    modele.setAngularPosition(angles);
    modele.plot(0, 'red', 1);
    while any([maquette.isMoving(ID(1)), maquette.isMoving(ID(2)), maquette.isMoving(ID(3))])
        pause(0.1);
    end
end


for i = 1:N
    pt = P3 + (P1 - P3) * (i/N);
    [q, ~] = modele.mod_geo_inv(pt(1), pt(2), pt(3));
    for j = 1:length(ID)
        maquette.setStepPosition(ID(j), angle2step(q(j), offset));
    end
    angles = [ step2angle(maquette.getStepPosition(ID(1)), offset), 
               step2angle(maquette.getStepPosition(ID(2)), offset), 
               step2angle(maquette.getStepPosition(ID(3)), offset) ];
    modele.setAngularPosition(angles);
    modele.plot(0, 'red', 1);
    while any([maquette.isMoving(ID(1)), maquette.isMoving(ID(2)), maquette.isMoving(ID(3))])
        pause(0.1);
    end
end