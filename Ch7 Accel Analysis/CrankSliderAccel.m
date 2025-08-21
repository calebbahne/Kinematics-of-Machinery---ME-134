% Crank slider
% Caleb Bahne

% Calculates angular velo of w3, lin velo of d for crank slider

% *Angle calculator for th3 and d of crank slider (degrees)*

% a,b,d = side lengths (a = L2, b = L3,... CW from driving)
% c is the offset (negative is down)
% th4 is fixed, unchanging

% th3 over the top (vector B -> A)
% d can change based on left right (negative if left of O2)
clc; clear;

%% 
% Get user inputs
a = 2;
b = 6;
c = -3; % offset above(+)/below (-) O2
th2 = 60;
w2 = -12;
alph2 = 5;
% Verify open/closed

%% Position Analysis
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

dDoDot_op = -a.*alph2.*sind(th2)-a.*w2.^2.*cosd(th2)+b.*alph3_op.*sind(th3_op)+b.*w3_op.^2.*cosd(th3_op);
dDoDot_cr = -a.*alph2.*sind(th2)-a.*w2.^2.*cosd(th2)+b.*alph3_cr.*sind(th3_cr)+b.*w3_cr.^2.*cosd(th3_cr);

%%
% Linear Accel
% Lin accel of A
AA = 1j.*alph2.*a.*exp(deg2rad(1j.*th2))-a.*w2.^2.*exp(deg2rad(1j.*th2));
AA_mag = abs(AA);
AA_ang = rad2deg(angle(AA));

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

AB_cr = dDoDot_cr;
AB_cr_mag = abs(AB_cr);
AB_cr_ang = rad2deg(angle(AB_cr));

%{
AB_op = AA + ABA_op;
AB_op_mag = abs(AB_op)
AB_op_ang = rad2deg(angle(AB_op))

AB_cr = AA + ABA_cr;
AB_cr_mag = abs(AB_cr);
AB_cr_ang = rad2deg(angle(AB_cr));
%}