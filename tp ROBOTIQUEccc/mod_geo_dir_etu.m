function THf = mod_geo_dir_etu(modele)
% MOD_GEO_DIR retourne la matrice de transformation homogène associée à
% l'organe terminal du modèle
%   THf = mod_geo_dir(modele)

% Vecteur contenant la longueur des segments
long_segment = modele.bodyLength;
 
% Vecteur contenant les configurations articulaires en rad
conf_artic = modele.getAngularPosition();


R0=rotation_Z_etu(conf_artic(1));
R1=rotation_Z_etu(conf_artic(2));
R2=rotation_Z_etu(conf_artic(3));

T0=[long_segment(1)*cos(conf_artic(1));long_segment(1)*sin(conf_artic(1));0];
T1=[long_segment(2)*cos(conf_artic(2));long_segment(2)*sin(conf_artic(2));0];
T2=[long_segment(3)*cos(conf_artic(3));long_segment(3)*sin(conf_artic(3));0];

TH0 = trans_homogene(R0,T0);
TH1=trans_homogene(R1,T1);
TH2=trans_homogene(R2,T2);

THf=TH0*TH1*TH2;

% A COMPLETER


end
