% Angular and linear acceleration calculator for general fourbar
% Includes position code
% Caleb Bahne

% Calculates omega3,4 (w3,w4) for general fourbar
% Uses these w3 and w4 to find linear velocities of A (23) and B (34)
% Also calculates vB/A
clc; clear;

%% User Input
% Position
a = 45;
b = 148.685;
c = 64.159;
d = 150;
w2 = 20*2*pi/60; % rad/sec (+ = CCW***)
time = 0:0.01:6;
th2 = rad2deg(w2*time); % use time if plot
alph2 = 0; % rad/sec^2 (+ = CCW) 

%Additional Position
thPB = -92.684; % angle between P and B
p = 15.62; % distance from A to P on link 3
delta = -19.4197; % Angle between GCS and LCS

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

%{
% Calc min transmission angles
% *Solve for minimum transmission angles mu1 and mu2 between links 3 and 4*
% Happens when links 2 and 1 are collinear

% Overlapped case: OA overlaps OO
mu_min_1 = acosd((b^2+c^2-(b-a)^2)/(2*b*c))

% Extended case: OA extended from OO
mu_min_2 = 180 - mu1
%}
%%
%{
% Toggle Positions (non-Grashof)

% Th2 toggled
% Happens when links 3 and 4 are collinear
th2_tog2 = acosd((a^2+d^2-b^2-c^2)/(2*a*d)-(b*c)/(a*d));
th2_tog1 = -th2_tog2;

% th2 can vary between th2_tog1 and 2, which are symmetric about the x axis

% th4 Toggled
% *Solves for minimum transmission angles mu1 and mu2 between links 3 and 4*
% Happens when links 2 and 3 are collinear
% Mu the same whether above or below the x axis. Symmetric
mu_th4tog1 = acosd(((a+b)^2+c^2-d^2)/(2*c*(a+b)))
mu_th4tog2 = -acosd(((a+b)^2+c^2-d^2)/(2*c*(a+b)))
%}

%% Additional code for PA on coupler
% Set up the Euler form
% Must convert to radians first. ***
% Rp = Ra + Rpa
Rp_op = a.*exp(1j.*deg2rad(th2)) + p.*exp(1j.*deg2rad(th3_op+thPB)); % use open condition here
Rp_cr = a.*exp(1j.*deg2rad(th2)) + p.*exp(1j.*deg2rad(th3_cr+thPB)); % use crossed condition here

% Separate real and imaginary form
Rpx_cr = real(Rp_cr);
Rpy_cr = imag(Rp_cr);

% Find the absolute positions with the delta form
RPX = Rpx_cr.*cosd(delta)-Rpy_cr.*sind(delta);
RPY = Rpx_cr.*sind(delta)+Rpy_cr.*cosd(delta);

%{
% Plot the results
figure(1);
plot(RPX, RPY);
title('Path of Point P (GCS)');
xlabel('X Position (in)');
ylabel('Y Position (in)');
grid on;
%}


%% Velocity Code
% Calculate angular velocities
w3_op = a.*w2./b.*sind(th4_op-th2)./sind(th3_op-th4_op); % Open
w3_cr = a.*w2./b.*sind(th4_cr-th2)./sind(th3_cr-th4_cr); % Crossed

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

%%
% Calculate vPA, relative velocity of P wrt A on link 3
% Open vPA
vPA_op = p.*w3_op.*(-sind(th3_op+thPB)+1j.*cosd(th3_op+thPB)); % Velocity of P wrt A   --- Just added thPB, untested.
vPA_op_mag = abs(vPA_op);
vPA_op_angle = rad2deg(angle(vPA_op));

% Crossed vPA
vPA_cr = p.*w3_cr.*(-sind(th3_cr)+1j.*cosd(th3_cr)); % Velocity of P wrt A
vPA_cr_mag = abs(vPA_cr);
vPA_cr_angle = rad2deg(angle(vPA_cr));

%% 
% Calculate vP 
% Open vP
vP_op = vA+vPA_op;
vP_op_mag = abs(vP_op);
vP_op_angle = rad2deg(angle(vP_op));

VP_op_X = real(vP_op).*cosd(delta)-imag(vP_op).*sind(delta);
VP_op_Y = real(vP_op).*sind(delta)+imag(vP_op).*cosd(delta);

% Open vP
vP_cr = vA+vPA_cr; 
vP_cr_mag = abs(vP_cr);
vP_cr_angle = rad2deg(angle(vP_cr));

VP_cr_X = real(vP_cr).*cosd(delta)-imag(vP_cr).*sind(delta);
VP_cr_Y = real(vP_cr).*sind(delta)+imag(vP_cr).*cosd(delta);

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
vA_GCS_ang = rad2deg(angle(vA_GCS));

% Separate real and imaginary form
vBx = real(vB_op);
vBy = imag(vB_op);

% Find the absolute positions with the delta form
vBX = vBx.*cosd(delta)-vBy.*sind(delta);
vBY = vBx.*sind(delta)+vBy.*cosd(delta);
vB_op_GCS = vBX+1j*vBY;
vB_op_GCS_mag = abs(vB_op_GCS);
vB_op_GCS_ang = rad2deg(angle(vB_op_GCS));

%% Acceleration
% A-F
A_op = c.*sind(th4_op);
A_cr = c.*sind(th4_cr);
B_op = b.*sind(th3_op);
B_cr = b.*sind(th3_cr);
C_op = a.*alph2.*sind(th2)+a.*w2.^2.*cosd(th2)+b.*w3_op.^2.*cosd(th3_op)-c.*w4_op.^2.*cosd(th4_op);
C_cr = a.*alph2.*sind(th2)+a.*w2.^2.*cosd(th2)+b.*w3_cr.^2.*cosd(th3_cr)-c.*w4_cr.^2.*cosd(th4_cr);
D_op = c.*cosd(th4_op);
D_cr = c.*cosd(th4_cr);
E_op = b.*cosd(th3_op);
E_cr = b.*cosd(th3_cr);
F_op = a.*alph2.*cosd(th2)-a.*w2.^2.*sind(th2)-b.*w3_op.^2.*sind(th3_op)+c.*w4_op.^2.*sind(th4_op);
F_cr = a.*alph2.*cosd(th2)-a.*w2.^2.*sind(th2)-b.*w3_cr.^2.*sind(th3_cr)+c.*w4_cr.^2.*sind(th4_cr);

%%
% Get alph3, 4
alph3_op = (C_op.*D_op-A_op.*F_op)./(A_op.*E_op-B_op.*D_op);
alph3_cr = (C_cr.*D_cr-A_cr.*F_cr)./(A_cr.*E_cr-B_cr.*D_cr);

alph4_op = (C_op.*E_op-B_op.*F_op)./(A_op.*E_op-B_op.*D_op);
alph4_cr = (C_cr.*E_cr-B_cr.*F_cr)./(A_cr.*E_cr-B_cr.*D_cr);

%%
% Get linear accels
% Point A
AA = 1j.*alph2.*a.*exp(deg2rad(1j.*th2))-a.*w2.^2.*exp(deg2rad(1j.*th2));
AA_mag = abs(AA);
AA_ang = rad2deg(angle(AA));

AA_ang_glob = AA_ang+delta;

% Point B wrt A
ABA_op = b.*alph3_op.*1j.*exp(deg2rad(1j.*th3_op))-b.*w3_op.^2.*exp(deg2rad(1j.*th3_op));
ABA_op_mag = abs(ABA_op);
ABA_op_ang = rad2deg(angle(ABA_op));

ABA_cr = b.*alph3_cr.*1j.*exp(deg2rad(1j.*th3_cr))-b.*w3_cr.^2.*exp(deg2rad(1j.*th3_cr));
ABA_cr_mag = abs(ABA_cr);
ABA_cr_ang = rad2deg(angle(ABA_cr));

% Point B (AB = AA + ABA)
AB_op = c.*alph4_op.*1j.*exp(deg2rad(1j.*th4_op))-c.*w4_op.^2.*exp(deg2rad(1j.*th4_op));
AB_op_mag = abs(AB_op);
AB_op_ang = rad2deg(angle(AB_op));

AB_cr = c.*alph4_cr.*1j.*exp(deg2rad(1j.*th4_cr))-c.*w4_cr.^2.*exp(deg2rad(1j.*th4_cr));
AB_cr_mag = abs(AB_cr);
AB_cr_ang = rad2deg(angle(AB_cr));

AB_cr_ang_glob = AB_cr_ang+delta;

% Find the absolute accelerations with the delta form
ABX_cr = real(AB_cr).*cosd(delta)-imag(AB_cr).*sind(delta);
ABY_cr = real(AB_cr).*sind(delta)+imag(AB_cr).*cosd(delta);

%% Additional Accel code for PA on coupler
% Point P (AP = AA + APA)
APA_op = p.*alph3_op.*1j.*exp(deg2rad(1j.*(thPB+th3_op)))-p.*w3_op.^2.*exp(deg2rad(1j.*(thPB+th3_op)));
APA_op_mag = abs(APA_op);
APA_op_ang = rad2deg(angle(APA_op));

APA_cr = p.*alph3_cr.*1j.*exp(deg2rad(1j.*(thPB+th3_cr)))-p.*w3_cr.^2.*exp(deg2rad(1j.*(thPB+th3_cr)));
APA_cr_mag = abs(APA_cr);
APA_cr_ang = rad2deg(angle(APA_cr));

AP_op = AA + APA_op;
AP_op_mag = abs(AP_op);
AP_op_ang = rad2deg(angle(AP_op));

AP_cr = AA + APA_cr;
AP_cr_mag = abs(AP_cr);
AP_cr_ang = rad2deg(angle(AP_cr));

% Separate real and imaginary form
APx_cr = real(AP_cr);
APy_cr = imag(AP_cr);

%{
% Find the absolute positions with the delta form
APX_cr = APx_cr.*cosd(delta)-APy_cr.*sind(delta);
APY_cr = APx_cr.*sind(delta)+APy_cr.*cosd(delta);

% Plot the results
figure(2);
plot(time, APX_cr); % deg/(deg/s)
title('X Acceleration of Point P (GCS)');
xlabel('Time (s)');
ylabel('X Acceleration (in/s^2)');
grid on;
%}

% Plot the position
figure(2);
plot(time, rad2deg(alph4_op)); % deg/(deg/s)
title('Rocker Acceleration');
xlabel('Time (s)');
ylabel('Angular Acceleration (deg/s^2)');
grid on;
%}

% Plot the results
figure(3);
plot(time, th4_op); % deg/(deg/s)
title('Rocker Angular Displacement');
xlabel('Time (s)');
ylabel('Angular Displacement (deg)');
grid on;

% Plot the results
figure(4);
plot(time, rad2deg(w4_op)); % deg/(deg/s)
title('Rocker Angular Velocity');
xlabel('Time (s)');
ylabel('Angular Velocity (deg/s)');
grid on;
%}

