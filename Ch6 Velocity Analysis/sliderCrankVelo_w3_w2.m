% Slider-crank th2 th3, w2 w3 calculator
% Caleb Bahne

%%
% *Angle and velo calculator for slider-crank (slider = input)*

% a,b,d = side lengths (L2,3,1
% c is the offset (negative is down).
% th4 is fixed.

% th3 goes over the top (vector directed B -> A)
% d can change based on left right (negative if left of O2).
clc; clear;

%% User Inputs
a = 40;
b = 120;
c = -20; % Offset +/-
d = 100;
dDot = 1200; % linear velocity, L/T
% th4 given (90?)
% slider right -> open (+180), but slider left... -> crossed, remove +180

%% Position Analysis
% *Calculate th2*

% Check the TDC and BDC positions (top dead center, bottom dc)
BDC = b-a;
TDC = b+a;
if d == BDC | d == TDC
    fprintf('TDC or BDC position; check b +- a\n'); % Possibly flat, switch pos
end

% Calculate K values
K1 = a.^2-b.^2+c.^2+d.^2;
K2 = -2.*a.*c;
K3 = -2.*a.*d;

% Calculate A-C
A = K1-K3;
B = 2.*K2;
C = K1+K3;

% Calculate th2
th2_1 = 2.*atand((-B+sqrt(B.^2-4.*A.*C))/(2.*A)); % open
th2_2 = 2.*atand((-B-sqrt(B.^2-4.*A.*C))/(2.*A)); % crossed

%% 
% *Calculate Theta3, d

% must use the open formula (+180) if the slider starts to the right of x=0
% slider left need closed (remove +180)
th3_1 = asind(-(a.*sind(th2_1)-c)/b) + 180; % (d = pos, slider on right)
th3_2 = asind(-(a.*sind(th2_2)-c)/b) + 180; % must use open form (crossed?)

% Optional, often not asked for in the problem
% Double check d (should be equal to the original d)
d_check1 = a.*cosd(th2_1)-b.*cosd(th3_1); % crossed: coupler down
d_check2 = a.*cosd(th2_2)-b.*cosd(th3_2); % open: coupler up

%% Velocity analysis 
% w2
w2_op = dDot.*cosd(th3_1)./(a.*(cosd(th2_1).*sind(th3_1)-sind(th2_1).*cosd(th3_1)))
w2_cr = dDot.*cosd(th3_2)./(a.*(cosd(th2_2).*sind(th3_2)-sind(th2_2).*cosd(th3_2)));

% w3
w3_op = a.*w2_op.*cosd(th2_1)./(b.*cosd(th3_1)) % open _1
w3_cr = a.*w2_cr.*cosd(th2_2)./(b.*cosd(th3_2)); % crossed _2

%%% Double check below here, used slider crank
% vA
vA_op = a.*w2_op.*(-sind(th2_1)+1j.*cosd(th2_1)); %a.*w2.*1j.*exp(1j.*deg2rad(th2))
vA_op_mag = abs(vA_op);
vA_op_angle = rad2deg(angle(vA_op)); % wrt positive x

% Open vAB
vAB_op = b.*w3_op.*(-sind(th3_1)+1j.*cosd(th3_1)); % open _1
vAB_op_mag = abs(vAB_op);
vAB_op_angle = rad2deg(angle(vAB_op));

% Crossed vBA
vAB_cr = b.*w3_cr.*(-sind(th3_2)+1j.*cosd(th3_2));
vBA_cr_mag = abs(vAB_cr);
vBA_cr_angle = rad2deg(angle(vAB_cr));

% Open vAB
vBA_op = - vAB_op;
vBA_op_mag = abs(vBA_op);
vBA_op_angle = rad2deg(angle(vBA_op));
