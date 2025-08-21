% Angular and linear velocity calculator for general fourbar
% Includes position code
% Caleb Bahne

% Calculates omega3,4 (w3,w4) for general fourbar
% Uses these w3 and w4 to find linear velocities of A (23) and B (34)
% Also calculates vB/A
clc; clear;

%% User Input
% Position
a = 1.36;
b = 2.69;
c = 1.8;
d = 3.947;
th2 = 180-47.339;

%Additional Position
thPA = 45; % angle between P and A
delta = 33; % Angle between GCS and LCS
p = 5; % distance from A to P on link 3

% Velocity
w2 = -13.7876; % rad/sec (+ = CCW)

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
th4_op = 2*atand(((-B-sqrt(B.^2-4*A.*C))./(2*A))); % Open-: coupler below x axis 2
% th4 at joint between links 1 and 4

th3_cr = 2*atand((-E+sqrt(E.^2-4*D.*F))./(2.*D)); % Crossed+
th3_op = 2*atand((-E-sqrt(E.^2-4*D.*F))./(2.*D)); % Open-
% th3 at joint between links 2 and 3

%% 
% Calculate the transmission angle
th_trans1 = abs(th3_cr-th4_cr); % Crossed
th_trans2 = abs(th3_op-th4_op); % Open

if th_trans1 < 90 % Crossed
    mu1 = th_trans1; 
else
    mu1 = 180-th_trans1;
end

if th_trans2 < 90 % Open
    mu2 = th_trans2;
else
    mu2 = 180-th_trans2;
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
vA_mag = abs(vA)
vA_angle = rad2deg(angle(vA)) % wrt positive x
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
vB_op_mag = abs(vB_op)
vB_op_angle = rad2deg(angle(vB_op)) % degrees

% Crossed vB
vB_cr = c.*w4_op.*(-sind(th4_cr)+1j.*cosd(th4_cr));
vB_cr_mag = abs(vB_cr);
vB_cr_angle = rad2deg(angle(vB_cr));

%%
% Calculate vPA, relative velocity of P wrt A on link 3
% Open vPA
vPA_op = p.*w3_op.*(-sind(th3_op)+1j.*cosd(th3_op)); % Velocity of P wrt A
vPA_op_mag = abs(vPA_op);
vPA_op_angle = rad2deg(angle(vPA_op));

% Crossed vPA
vPA_cr = p.*w3_cr.*(-sind(th3_cr)+1j.*cosd(th3_cr)); % Velocity of P wrt A
vPA_cr_mag = abs(vPA_cr);
vPA_cr_angle = rad2deg(angle(vPA_cr));

%% 
% Calculate vP ----- Double check
% Open vP
vP_op = vA+vPA_op; %%%%%%
vP_op_mag = abs(vP_op);
vP_op_angle = rad2deg(angle(vP_op));

% Open vP
vP_cr = vA+vPA_cr; %%%%%%%
vP_cr_mag = abs(vP_cr);
vP_cr_angle = rad2deg(angle(vP_cr));

%%
% Velocity Ratio, Mech Adv
vIn = vA;
vOut = vB_op;
veloRatio = vOut/vIn;
mechAdv = vIn/vOut;

%%
% Convert back to global
% Separate real and imaginary form
vAx = real(vA);
vAy = imag(vA);

% Find the absolute positions with the delta form
vAX = vAx.*cosd(delta)-vAy.*sind(delta);
vAY = vAx.*sind(delta)+vAy.*cosd(delta);
vA_GCS = vAX+1j*vAY;
vA_GCS_mag = abs(vA_GCS);
vA_GCS_ang = rad2deg(angle(vA_GCS))

% Separate real and imaginary form
vBx = real(vB_op);
vBy = imag(vB_op);

% Find the absolute positions with the delta form
vBX = vBx.*cosd(delta)-vBy.*sind(delta);
vBY = vBx.*sind(delta)+vBy.*cosd(delta);
vB_op_GCS = vBX+1j*vBY;
vB_op_GCS_mag = abs(vB_op_GCS);
vB_op_GCS_ang = rad2deg(angle(vB_op_GCS))

