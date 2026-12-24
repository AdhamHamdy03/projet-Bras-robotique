clear all
close all

%% 2.2/ Construction et affichage d’un 3R plan
% =========================================================================

% Question 2.2.1 : déclaration du modèle r3
modele = robot ('model' , [0.5 ,0.3 ,0.2 ]);


% Question 2.2.2 : affichage du modèle
% -------------------------------------------------------------------------
% CODE A COMPLETER
modele.plot(0,'red',0);
hold on ;

% Question 2.2.3 : robot r3 en [pi/2,0,0] + vérification graphique
% -------------------------------------------------------------------------
% CODE A COMPLETER
modele.setAngularPosition([0.3, 0, 0]);
position = modele. getAngularPosition ()
modele.plot(0,'red',0);
hold on ;
%% 2.3/ Fonctionnalités élémentaires
%----------------------------------------------------------------------

% Question 2.3.1 : matrice de rotation d’un angle alpha autour de l’axe Z
% -------------------------------------------------------------------------
a=0.3
rotation_Z_etu(a);
modele.plot(0,'red',0);
R=rotation_Z_etu(a)
% CODE A COMPLETER

% Question 2.3.2 : retourne alpha à partir d’une matrice de rotation
% -------------------------------------------------------------------------
% CODE A COMPLETER

inv_rotation_Z_etu(R)


% Question 2.3.3 : matrice de transformation homogène
% -------------------------------------------------------------------------
% CODE A COMPLETER
T=[1;1;1]
trans_homogene_etu(R,T)
%% 2.4/ Calcul du modèle géométrique direct et inverse
%----------------------------------------------------------------------

% Question 2.4.1 : fonction matlab qui retourne les matrices de transformation homogène
% -------------------------------------------------------------------------
% CODE A COMPLETER
mod_geo_dir_etu(modele)


% Question 2.4.2 : Tester la fonction mod_geo_dir_etu() 
% -------------------------------------------------------------------------
% CODE A COMPLETER

modele.plot(0,'red',0);
T = modele.mod_geo_dir()
% Question 2.4.3 : Utilisation du modèle inverse
% -------------------------------------------------------------------------
% CODE A COMPLETER
[s1,s2]=modele.mod_geo_inv(0.5,0.5,pi/2);
modele.setAngularPosition(s1)
TH=mod_geo_dir_etu(modele);
modele.plot(0,'red',0)
modele.setAngularPosition(s2)
modele.plot(1,'green',0)


% Question 2.4.4 : cible [1.0 1.0 3*pi/2]
% -------------------------------------------------------------------------
% CODE A COMPLETER

%cible [1.0 1.0 3*pi/2]
[s1,s2]=modele.mod_geo_inv(1,1,3*pi/2);
modele.setAngularPosition(s1)
modele.plot(0,'red',0)
pause(5)
modele.setAngularPosition(s2)
modele.plot(1,'green',0)
TH=mod_geo_dir_etu(modele)

%% 3) Génération de trajectoires par interpolation
% =========================================================================

% Question 3.1.1 : interpolation articulaire
% -------------------------------------------------------------------------
% CODE A COMPLETER
tetha_init= modele.getAngularPosition ();
tetha_f=[pi/2,pi/3,pi/4];

N=100
tethaa=(abs(tetha_f-tetha_init)/N)

for i=1:N 
    
    tetha_init=tetha_init + tethaa
    modele.setAngularPosition(tetha_init)
    modele.plot(0,'red',0)
    
    pause(0.01)
end 


% Question 3.1.2 : avantages/inconvénients
% -------------------------------------------------------------------------

% Question 3.2.1 : interpolation opérationnelle
% -------------------------------------------------------------------------
% CODE A COMPLETER

% Question 3.2.2 : avantages/inconvénients
% -------------------------------------------------------------------------


