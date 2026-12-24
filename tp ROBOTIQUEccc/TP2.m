% L3 Elec/Méca – LU3MEE01
% TP2

clear all
clc

% Paramètres de la communications série
PORT = 15;       % A modifier avec le n° du port COM utilisé

%% 2.1 Prise en main du contrôle des moteurs
% =========================================================================
ID = 3;                                 % ID du moteur terminal
maquette = robot('real',PORT,1000000);  % Connexion aux moteurs


% 2.1.6 : utilisation de la fonction setStepPosition
% -------------------------------------------------------------------------
maquette.setStepPosition(ID,230);


pause(1)
% 2.1.7 : utilisation de la fonction setSpeed
% -------------------------------------------------------------------------
maquette.setSpeed(ID,100);

maquette.setStepPosition(ID,230);




%% 2.2 Caractérisation des actionneurs
% =========================================================================
offset=512;
r=angle2step(100,offset);
q = step2angle(100,offset);

% 2.2.12 : tracé des posistions en fonction du temps

%Pour une vitesse moyenne choisie
    vit=50   
    pos=[];
    temps=[];
    maquette.setSpeed(ID,vit);
    maquette.setStepPosition(ID,230); % position initiale;
    pause(5);
    maquette.setStepPosition(ID,800); % position finale;
    tic; % t0
    while maquette.isMoving(ID) == 1;
       position_inter=maquette.getStepPosition(ID);
        pos=[pos,position_inter];
        temps=[temps,toc];

 %2.2.12.a: Pour plusieurs vitesse
%Position en pas moteur
vit=[50,100,300]; 
for i=1:length(vit)
    
    pos=[];
    temps=[];
     maquette.setSpeed(ID,vit(i));
     maquette.setStepPosition(ID,230); % pos init;
     pause(5);
    maquette.setStepPosition(ID,800); % pos finale;
    tic; % t0
    while maquette.isMoving(ID) == 1;
        position_inter=maquette.getStepPosition(ID);
        pos=[pos,position_inter];
        temps=[temps,toc];
        

     end
     figure(1)
     hold on
     plot(temps,pos);
     title('trajectoire a une vitesse moyenne en fonction de temps en pas moteurs pos')
     xlabel('temps')
     ylabel('pos')
     %pause(1)
end

%Position en radians

for i=1:length(vit)
    
 pos=[];
 temps=[];
    maquette.setSpeed(ID,vit(i));
    maquette.setStepPosition(ID,230); % pos init;
    pause(5);
    maquette.setStepPosition(ID,800); % pos finale;
    tic; % t0
    while maquette.isMoving(ID) == 1;
       position_inter=maquette.getStepPosition(ID);
        pos=[pos,position_inter];
        temps=[temps,toc];
        f=step2angle(pos,offset);

     end
     figure(7)
     hold on
     plot(temps,f);
     title('trajectoire a une vitesse moyenne en fonction de temps en radians')
     xlabel('temps')
     ylabel('angle')
     %pause(1)
 end
 

 
%%
% % 2.2.14 : tracé des vitesses en fonction du temps
% % -------------------------------------------------------------------------
vit=[];
temps=[];
  maquette.setSpeed(ID,100);
  maquette.setStepPosition(ID,250);%position initiale
    pause(5);
    maquette.setStepPosition(ID,950); % position finale;
    
     tic % t0
    while maquette.isMoving(ID) == 1
        vitesse_inter=maquette.getSpeed(ID);
        vit=[vit,vitesse_inter];
        temps=[temps,toc];
       

     end
     figure(2)
     hold on
     plot(temps,vit);
     title('evolution de la vitess tr/min de l actionneur en fonction du temps')
     

     %pause(1)

%%
% 2.2.15 : tracé des positions estimées par différence finie
offset=512;
vit=[50,100,300]; 
for i=1:length(vit)
    
    pos=[];
    posrad=[];
    temps=[];
     maquette.setSpeed(ID,vit(i));
     maquette.setStepPosition(ID,250); % pos init;
     pause(5);
     maquette.setStepPosition(ID,800); % pos finale;



    
     vitesse_estime=[0];
       j=1;

      tic;
    while maquette.isMoving(ID)
       position_inter=maquette.getStepPosition(ID);
       pos=[pos,position_inter];
       position_inter=step2angle(maquette.getStepPosition(ID),offset);
       posrad=[posrad position_inter];
       temps=[temps toc];

       if j>1
        current_speed = (posrad(j)-posrad(j-1))/(temps(j)-temps(j-1)); 
        current_speed=maquette.getSpeed(ID); %comme ca on pourra récuperer la vitesse lu sur le moteur
        vitesse_estime= [vitesse_estime current_speed];
       end
        j=j+1;
         end

     vitesse_tpm = vitesse_estime*0.111 ; %converstion en rpm

     figure(3)
     hold on
     plot(temps, vitesse_tpm);
     xlabel('Temps (s)');
     ylabel('vitesse en tpm');
   

    
     grid on;
end

%% -------------------------------------------------------------------------
% À compléter

% 2.2.16 : répétabilité des vitesses et positions 
% -------------------------------------------------------------------------
% À compléter
offset =512;
for i=50:50:200
vit=[i,i,i];
for i=1:length(vit)
    
 pos=[];
 temps=[];
    maquette.setSpeed(ID,vit(i));
    maquette.setStepPosition(ID,230); % pos init;
    pause(5);
    maquette.setStepPosition(ID,800) % pos finale;
    tic; % t0
    while maquette.isMoving(ID) == 1
        position_inter=maquette.getStepPosition(ID);
        pos=[pos,position_inter];
        temps=[temps,toc];
        f=step2angle(pos,offset);
        
    end
    
     figure(4)
   
     plot(temps,pos);
     hold on
    ylim([0, 900]);
     hold on
     erreur =abs( 800-pos(end))

    
     %pause(1)
end

end
   
%%
% 2.2.19 : tracé des positions en fonction du temps pour le 1er moteur
% -------------------------------------------------------------------------
position=maquette.getStepPosition(46)
offset =512;
for i=50:50:200
vit=[i,i,i];
for i=1:length(vit)
    
 pos=[];
 temps=[];
    maquette.setSpeed(ID,vit(i));
    maquette.setStepPosition(ID,limit(250,248,796)); % pos init;
    pause(5);
    maquette.setStepPosition(ID,limit(800,248,796)) % pos finale;
    tic; % t0
    while maquette.isMoving(ID) == 1
        position_inter=maquette.getStepPosition(ID);
        pos=[pos,position_inter];
        temps=[temps,toc];
        f=step2angle(pos,offset);
        
    end
    
     figure(4)
     plot(temps,pos);
     hold on
      erreur =abs( 800-pos(end))
        ylim([0,900])
     title=['l’évolution de la position du moteur en fonction du temps, pour différentes valeurs de vitesse de rotation avec la limite des positions' ];
     pause(1)
end

end
%% 2.3 Maquette du robot 3R plan
% =========================================================================
% À compléter
