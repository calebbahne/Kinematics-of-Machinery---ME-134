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
a = 1.4;
b = 4;
c = 1; % offset above(+)/below (-) O2
th2 = 45;
w2 = 10;
% Verify open/closed

%% Position Analysis
% *Calculate Theta3 (over the top*)
th3_cr = asind((a.*sind(th2)-c)/b); % crossed (d = pos, slider on right of O2)
th3_op = asind(-(a.*sind(th2)-c)/b) + 180; % open (d = neg, slider on left)

% Calculate d
d_cr = a.*cosd(th2)-b.*cosd(th3_cr); % crossed (left of O2) 1
d_op = a.*cosd(th2)-b.*cosd(th3_op); % open (right of O2) 2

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
