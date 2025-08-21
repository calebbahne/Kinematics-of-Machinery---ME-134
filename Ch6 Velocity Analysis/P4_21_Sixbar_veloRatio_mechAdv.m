% P4-21
% Angular and linear velocity calculator for general fourbar
% And Crank slider
% Includes position code
% Caleb Bahne

% Calculates omega3,4 (w3,w4) for general fourbar
% Uses these w3 and w4 to find linear velocities of A (23) and B (34)
% Also calculates vB/A
clc; clear;

%% User Input - Gen Fourbar
% Position
a = 15;
b = 45.8;
c = 18.1;
d = 61.9;
th2 = 68.3;

%Additional Position
thPA = 0; % angle between P and A
delta = -23.3; % Angle between GCS and LCS
p = -1; % distance from A to P on link 3

% Velocity
w2 = 6.6667; % rad/sec (+ = CCW)

%% Position Code
% *Solve for th3, th4*

% Calculate K values
K1 = d./a;
K2 = d./c;
K3 = (a.^2-b.^2+c.^2+d.^2)./(2.*a.*c);
K4 = d./b;
K5 = (c.^2-a.^2-b.^2-d.^2)./(2.*a.*b);

% Calculate A-F
A = cosd(th2)-K1-K2.*cosd(th2)+K3; % use cosd and sind every time*
B = -2*sind(th2);
C = K1-(K2+1).*cosd(th2)+K3;
D = cosd(th2)-K1+K4.*cosd(th2)+K5; % Don't actually need dots here
E = -2.*sind(th2);
F = K1+(K4-1).*cosd(th2)+K5;

% Calculate theta values
th4_cr = 2*atand(((-B+sqrt(B.^2-4*A.*C))./(2*A))); % Crossed+: coupler (L3) above X 1
th4_op = 2*atand(((-B-sqrt(B.^2-4*A.*C))./(2*A))); % Open-: coupler below x axis
% th4 at joint between links 1 and 4

th3_cr = 2*atand((-E+sqrt(E.^2-4*D.*F))./(2.*D)); % Crossed+
th3_op = 2*atand((-E-sqrt(E.^2-4*D.*F))./(2.*D)); % Open-
% th3 at joint between links 2 and 3

%% 
% Calculate the transmission angle
th_transCr = abs(th3_cr-th4_cr); % Crossed
th_transOp = abs(th3_op-th4_op); % Open

if th_transCr < 90 % Crossed
    muCr = th_transCr; 
else
    muCr = 180-th_transCr;
end

if th_transOp < 90 % Open
    muOp = th_transOp;
else
    muOp = 180-th_transOp;
end

%% Additional code for PA on coupler
%{
% Set up the Euler form
% Must convert to radians first. ***
PA = 8.9; % length between P and A
Rp = a.*exp(1j.*deg2rad(th2)) + PA.*exp(1j.*deg2rad(th3_op+thPA)); % use open condition here

% Separate real and imaginary form
Rpx = real(Rp);
Rpy = imag(Rp);

% Find the absolute positions with the delta form
RX = Rpx.*cosd(delta)-Rpy.*sind(delta);
RY = Rpx.*sind(delta)+Rpy.*cosd(delta);

% Plot the results
plot(RX, RY);
title('Path of Point P (GCS)');
xlabel('X Position (in)');
ylabel('Y Position (in)');
grid on;
%}

%% Velocity Code
% Calculate angular velocities
w3_op = a.*w2./b.*sind(th4_op-th2)./sind(th3_op-th4_op); % Open
w3_cr = a.*w2./b.*sind(th4_op-th2)./sind(th3_cr-th4_cr); % Crossed

w4_op = a.*w2./c.*sind(th2-th3_op)./sind(th4_op-th3_op); % Open
w4_cr = a.*w2./c.*sind(th2-th3_cr)./sind(th4_cr-th3_cr); % Crossed

%%
% Calculate vA
% Calculate linear velocities (need open and crossed)
vA = a.*w2.*(-sind(th2)+1j.*cosd(th2)); %a.*w2.*1j.*exp(1j.*deg2rad(th2))
vA_mag = abs(vA);
vA_angle = rad2deg(angle(vA)); % wrt positive x
%vA_x = real(vA);
%vA_y = imag(vA);
% Note: vA same whether open or crossed.

%%
% Calculate vBA
% Open vBA
vBA_op = b.*w3_op.*(-sind(th3_op)+1j.*cosd(th3_op));
vBA_op_mag = abs(vBA_op);
vBA_op_angle = rad2deg(angle(vBA_op));
%vBA_op_x = real(vBA_op);
%vBA_op_y = imag(vBA_op);

% Crossed vBA
vBA_cr = b.*w3_cr.*(-sind(th3_cr)+1j.*cosd(th3_cr));
vBA_cr_mag = abs(vBA_cr);
vBA_cr_angle = rad2deg(angle(vBA_cr));

%% 
% Calculate vB
% Open vB
vB_op = c.*w4_op.*(-sind(th4_op)+1j.*cosd(th4_op));
vB_op_mag = abs(vB_op);
vB_op_angle = rad2deg(angle(vB_op)); % degrees

% Crossed vB
vB_cr = c.*w4_op.*(-sind(th4_cr)+1j.*cosd(th4_cr));
vB_cr_mag = abs(vB_cr);
vB_cr_angle = rad2deg(angle(vB_cr));

% Save velo and ang velo
vA_mag1 = vA_mag;
w2_cr = w2;

%%%%%%%%%%%%%%%%%%%%%%%%
% Velo calculator for crank slider
% Caleb Bahne

% Calculates angular velo of w3, lin velo of d for crank slider

% *Angle calculator for th3 and d of crank slider (degrees)*

% a,b,d = side lengths (a = L2, b = L3,... CW from driving)
% c is the offset (negative is down)
% th4 is fixed, unchanging

% th3 over the top (vector B -> A)
% d can change based on left right (negative if left of O2)
%clc; clear;

%% Get user inputs - crank slider
a = 18.1;
b = 23.1;
c = -(59.2-61.9*cosd(delta)); % offset above(+)/below (-) O2
th2 = th4_op-90+delta;
w2 = w4_op;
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

%% Velocity Ratio, Mechanical advantage
veloRatio = abs(dDot_op/vA_mag1) % mag1 used only because code combined.
mechAdv = 1/veloRatio