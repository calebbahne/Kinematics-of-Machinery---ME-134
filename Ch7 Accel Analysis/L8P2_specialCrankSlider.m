% Caleb Bahne
% Lab 8 P2 Special Sixbar w/ Crank Slider
clear; clc;

%% Get lengths
% Get lengths
a = 0.80;
d = 1.85;
c = 3.25; % offset
a_2 = 2.97;
b_2 = 2.61;
th2 = 241;
th1 = 278.5-180;
w2 = 40/60;
alph2_1 = -1500/60/60;

%% Solve for unknown dimensions
gamma = th1-(th2-180);
b = sqrt(a^2+d^2-2*a*d*cosd(gamma));
b_1 = b;
phi = acosd((a^2-d^2-b.^2)./(-2*d.*b));
th3 = phi + th1;

%% Velocities
w3 = (a.*w2.*sind(th2)+a.*w2.*cosd(th2)./tand(th3))./(b.*sind(th3)+b.*cosd(th3)./tand(th3));
bDot = (a.*w2.*cosd(th2)-b.*w3.*cosd(th3))./sind(th3);
vSlip_1 = bDot;

%% Acceleration
AA_true_t = 1j.*alph2_1.*a.*exp(deg2rad(1j.*th2));
AA_true_n = -a.*w2.^2.*exp(deg2rad(1j.*th2));
AA_true = 1j.*alph2_1.*a.*exp(deg2rad(1j.*th2))-a.*w2.^2.*exp(deg2rad(1j.*th2));
AA_true_mag = abs(AA_true)
AA_true_ang = rad2deg(angle(AA_true))

% Solve for the tangential part of AA wrt O4, avoiding bDoDot calculations
% ***There's coriolis and slip accelerations, can avoid slip geometrically
lamda = th2-180;
rho = lamda-th3+90;
alph2 = (-a*alph2_1*sind(rho)-a*w2^2*cosd(rho)-2*bDot*w3)/b;

%alph2 = abs((AA_true+b*w3^2*exp(deg2rad(1j*(th3))))/(1j*b*exp(deg2rad(1j*th3))));

%% Crank Slider Code
% Change the variables to match the crank slider
a = a_2;
b = b_2;
th2 = th3;
w2 = w3;

% Position Analysis
% *Calculate Theta3 (over the top*)
th3_cr = asind((a.*sind(th2)-c)/b); % crossed (d = pos, slider on right of O2)
th3_op = asind(-(a.*sind(th2)-c)/b) + 180; % open (d = neg, slider on left)

% Calculate d
d_cr = a.*cosd(th2)-b.*cosd(th3_cr); % crossed (left of O2)
d_op = a.*cosd(th2)-b.*cosd(th3_op); % open (right of O2)

%% Velo Analysis
% w3 Ang velo
w3_op = a./b.*cosd(th2)./cosd(th3_op).*w2; % Open
w3_cr = a./b.*cosd(th2)./cosd(th3_cr).*w2; % Crossed

% dDot slider linear velocity
dDot_op = -a.*w2.*sind(th2)+b.*w3_op.*sind(th3_op); % Open
dDot_cr = -a.*w2.*sind(th2)+b.*w3_cr.*sind(th3_cr); % crossed
% Note: Negative values indicate that the velocity is to the left.

% Linear velocities
% vA
vA = a.*w2.*(-sind(th2)+1j.*cosd(th2)); %a.*w2.*1j.*exp(1j.*deg2rad(th2))
vA_mag = abs(vA);
vA_angle = rad2deg(angle(vA)); % wrt positive x

% Open vAB
vAB_op = b.*w3_op.*(-sind(th3_op)+1j.*cosd(th3_op));
vAB_op_mag = abs(vAB_op);
vAB_op_angle = rad2deg(angle(vAB_op));

% Crossed vBA
vAB_cr = b.*w3_cr.*(-sind(th3_cr)+1j.*cosd(th3_cr)); % 1 = crossed
vBA_cr_mag = abs(vAB_cr);
vBA_cr_angle = rad2deg(angle(vAB_cr));

% Open vAB
vBA_op = - vAB_op;
vBA_op_mag = abs(vBA_op);
vBA_op_angle = rad2deg(angle(vBA_op));

%% Acceleration
% Get alph3, dDotDot
alph3_op = (a.*alph2.*cosd(th2)-a.*w2.^2.*sind(th2)+b.*w3_op.^2.*sind(th3_op))./(b.*cosd(th3_op));
alph3_cr = (a.*alph2.*cosd(th2)-a.*w2.^2.*sind(th2)+b.*w3_cr.^2.*sind(th3_cr))./(b.*cosd(th3_cr));

dDoDot_op = -a.*alph2.*sind(th2)-a.*w2.^2.*cosd(th2)+b.*alph3_op.*sind(th3_op)+b.*w3_op.^2.*cosd(th3_op)
dDoDot_cr = -a.*alph2.*sind(th2)-a.*w2.^2.*cosd(th2)+b.*alph3_cr.*sind(th3_cr)+b.*w3_cr.^2.*cosd(th3_cr);

%%
% Linear Accel
% Lin accel of A (which is truly point B)
AA = 1j.*alph2.*a.*exp(deg2rad(1j.*th2))-a.*w2.^2.*exp(deg2rad(1j.*th2));
AA_mag = abs(AA);
AA_ang = rad2deg(angle(AA));

AB_true_mag = AA_mag 
AB_true_ang = AA_ang

% Point B wrt A
ABA_op = b.*alph3_op.*1j.*exp(deg2rad(1j.*th3_op))-b.*w3_op.^2.*exp(deg2rad(1j.*th3_op));
ABA_op_mag = abs(ABA_op);
ABA_op_ang = rad2deg(angle(ABA_op));

ABA_cr = b.*alph3_cr.*1j.*exp(deg2rad(1j.*th3_cr))-b.*w3_cr.^2.*exp(deg2rad(1j.*th3_cr));
ABA_cr_mag = abs(ABA_cr);
ABA_cr_ang = rad2deg(angle(ABA_cr));

% Point B
% AB = bDoDot
AB_op = dDoDot_op;
AB_op_mag = abs(AB_op);
AB_op_ang = rad2deg(angle(AB_op));

AC_true_mag = AB_op_mag
AC_true_ang = AB_op_ang

AB_cr = dDoDot_cr;
AB_cr_mag = abs(AB_cr);
AB_cr_ang = rad2deg(angle(AB_cr));

