% Slider-crank 
% Caleb Bahne

%%
% *Angle and velo calculator for slider-crank (slider = input)*

% a,b,d = side lengths (L2,3,1
% c is the offset (negative is down).
% th4 is fixed.
% Slider on right of A: open. If on left, gotta change code to match crank
%     slider crossed, change the + 180

% th3 goes over the top (vector directed B -> A)
% d can change based on left right (negative if left of O2).
clc; clear;

%% User Inputs
a = 3.5;
b = 10;
c = 1; % Offset +/-
d = -8; % If d is -, you have to change?
dDot = 24; % linear velocity, L/T
dDoDot = -4; % linear accel, L/T^2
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
th2_op = 2.*atand((-B+sqrt(B.^2-4.*A.*C))/(2.*A)); % open 1
th2_cr = 2.*atand((-B-sqrt(B.^2-4.*A.*C))/(2.*A)); % crossed 2

%% 
% *Calculate Theta3, d

% must use the open formula (+180) if the slider starts to the right of x=0
% slider left need closed (remove +180 and the - sign inside sind(-****))
th3_op = asind(-(a.*sind(th2_op)-c)/b) + 180; % (d = pos, slider on right)
th3_cr = asind(-(a.*sind(th2_cr)-c)/b) + 180; % must use open form (crossed?)

% Optional, often not asked for in the problem
% Double check d (should be equal to the original d)
d_check1 = a.*cosd(th2_op)-b.*cosd(th3_op); % crossed: coupler down
d_check2 = a.*cosd(th2_cr)-b.*cosd(th3_cr); % open: coupler up

%% Velocity analysis 
% w2
w2_op = dDot.*cosd(th3_op)./(a.*(cosd(th2_op).*sind(th3_op)-sind(th2_op).*cosd(th3_op)));
w2_cr = dDot.*cosd(th3_cr)./(a.*(cosd(th2_cr).*sind(th3_cr)-sind(th2_cr).*cosd(th3_cr)));

% w3
w3_op = a.*w2_op.*cosd(th2_op)./(b.*cosd(th3_op)); % open _1
w3_cr = a.*w2_cr.*cosd(th2_cr)./(b.*cosd(th3_cr)); % crossed _2 % May be -

% Double check below here, used slider crank
% vA
vA_op = a.*w2_op.*(-sind(th2_op)+1j.*cosd(th2_op)); %a.*w2.*1j.*exp(1j.*deg2rad(th2))
vA_op_mag = abs(vA_op);
vA_op_angle = rad2deg(angle(vA_op)); % wrt positive x

% Open vAB
vAB_op = b.*w3_op.*(-sind(th3_op)+1j.*cosd(th3_op)); % open _1
vAB_op_mag = abs(vAB_op);
vAB_op_angle = rad2deg(angle(vAB_op));

% Crossed vBA
vAB_cr = b.*w3_cr.*(-sind(th3_cr)+1j.*cosd(th3_cr));
vBA_cr_mag = abs(vAB_cr);
vBA_cr_angle = rad2deg(angle(vAB_cr));

% Open vAB
vBA_op = - vAB_op;
vBA_op_mag = abs(vBA_op);
vBA_op_angle = rad2deg(angle(vBA_op));

%% Accelerations
% Angular accelerations
alph2_op = (a.*w2_op.^2.*(cosd(th2_op).*cosd(th3_op)+sind(th2_op).*sind(th3_op))-b.*w3_op.^2+dDoDot.*cosd(th3_op))./(a.*(cosd(th2_op).*sind(th3_op)-sind(th2_op).*cosd(th3_op)))
alph2_cr = (a.*w2_cr.^2.*(cosd(th2_cr).*cosd(th3_cr)+sind(th2_cr).*sind(th3_cr))-b.*w3_cr.^2+dDoDot.*cosd(th3_cr))./(a.*(cosd(th2_cr).*sind(th3_cr)-sind(th2_cr).*cosd(th3_cr)))

alph3_op = (a.*alph2_op.*cosd(th2_op)-a.*w2_op.^2.*sind(th2_op)+b.*w3_op.^2.*sind(th3_op))./(b.*cosd(th3_op))
alph3_cr = (a.*alph2_cr.*cosd(th2_cr)-a.*w2_cr.^2.*sind(th2_cr)+b.*w3_cr.^2.*sind(th3_cr))./(b.*cosd(th3_cr))

alph4_op = alph3_op;
alph4_cr = alph3_cr;

% Linear Accelerations
% Point A
AA_op = 1j.*alph2_op.*a.*exp(deg2rad(1j.*th2_op))-a.*w2_op.^2.*exp(deg2rad(1j.*th2_op));
AA_op_mag = abs(AA_op)
AA_op_ang = rad2deg(angle(AA_op))

AA_cr = 1j.*alph2_cr.*a.*exp(deg2rad(1j.*th2_cr))-a.*w2_cr.^2.*exp(deg2rad(1j.*th2_cr));
AA_cr_mag = abs(AA_cr)
AA_cr_ang = rad2deg(angle(AA_cr))

% Point B wrt A
ABA_op = b.*alph3_op.*1j.*exp(deg2rad(1j.*th3_op))-b.*w3_op.^2.*exp(deg2rad(1j.*th3_op));
ABA_op_mag = abs(ABA_op);
ABA_op_ang = rad2deg(angle(ABA_op));

ABA_cr = b.*alph3_cr.*1j.*exp(deg2rad(1j.*th3_cr))-b.*w3_cr.^2.*exp(deg2rad(1j.*th3_cr));
ABA_cr_mag = abs(ABA_cr);
ABA_cr_ang = rad2deg(angle(ABA_cr));

% Point B
% AB = dDoDot
AB = dDoDot;
AB_mag = abs(AB);
AB_ang = rad2deg(angle(AB));
