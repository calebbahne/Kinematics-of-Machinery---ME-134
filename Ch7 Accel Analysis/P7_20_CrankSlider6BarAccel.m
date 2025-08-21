% Velo calculator for crank slider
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
a = 1;
b = 5;
c = 0; % offset above(+)/below (-) O2
th2 = 45;
w2 = 1;
alph2 = 0;
% Verify open/closed

% Additional inputs for sixbar
DB = 1.5;
L6 = 3;
th6 = 195.566;
vD = 0.4;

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

%% Modification for Sixbar
% AB t and n
AB_n = a*w2^2*exp(deg2rad(1j*(th2+180)));
AB_t = 0;

% ADB t and n
ADB_t = DB*alph3_op*exp(deg2rad(1j*(th3_op-90)));
ADB_n = DB*w3_op^2*exp(deg2rad(1j*(th3_op)));

% ADB slip
% Temporary change in a,c,w to account for orientation
b_cr = DB;
w6 = vD/L6;
c = L6;
w4_cr = w3_op; % w6?
th4_cr = th6;
th3_cr = th3_op; % Because crank slider open

bDot_cr = (-a.*w2.*sind(th2)+w4_cr.*(b_cr.*sind(th3_cr)+c.*sind(th4_cr)))./cosd(th3_cr); % Crossed = 2 % 
DB_dot = dDot_cr;
bDoDot_cr = -(a.*w2.^2.*(b_cr.*cosd(th3_cr-th2)+c.*cosd(th4_cr-th2))+a.*alph2.*(b_cr.*sind(th2-th3_cr)-c.*sind(th4_cr-th2))+2.*bDot_cr.*c.*w4_cr.*sind(th4_cr-th3_cr)-w4_cr.^2.*(b_cr.^2+c.^2+2.*b_cr.*c.*cosd(th4_cr-th3_cr)))./(b_cr+c.*cosd(th4_cr-th3_cr));

ADB_slip = bDoDot_cr*exp(deg2rad(1j*(th3_op-180))); % Double check

% ADB Coriolis
ADB_cor = abs(2*DB_dot*w3_op)*exp(deg2rad(1j*(th3_op+90)));

% AD n and t
AD_n = L6*w6^2*exp(deg2rad(1j*(th6-180)));
denom = L6*exp(deg2rad(1j*(th6+90)));

% Solve for alph6
alph6 = abs(AB_n+AB_t+ADB_t+ADB_n+ADB_slip+ADB_cor-AD_n)./abs(denom)