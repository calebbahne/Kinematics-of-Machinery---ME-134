% Inverted crank-slider velo calculator
% Caleb Bahne

%%
% Position: Solves for th4, th3, b of an inverted crank slider
% Velo: Solves for vA, vB4, w3, w4, vSlip, bDot

% Given a,c,d,th2.
% th3 over the top, gamma to left of th4
% Know th3 = th4 + gamma.
clear; clc;

%% User Inputs
a = 9;
c = 3;
d = 7;
th2 = 85;
gamma = 75; % between L4 extension and L3
w2 = -15;

%% Position Analysis
% Solve for th4, th3, b

% Find PQR
P = a.*sind(th2).*sind(gamma)+(a.*cosd(th2)-d).*cosd(gamma);
Q = -a*sind(th2).*cosd(gamma)+(a.*cosd(th2)-d).*sind(gamma);
R = -c.*sind(gamma);

% Find STU
S = R-Q;
T = 2*P;
U = Q+R;

% Find th4 and b
th4_op = 2.*atand((-T+sqrt(T.^2-4.*S.*U))./(2.*S)); % open** 1
th4_cr = 2.*atand((-T-sqrt(T.^2-4.*S.*U))./(2*S)); % crossed 2

th3_op = th4_op+gamma; % open
th3_cr = th4_cr+gamma +180; % the +180 is necessary to get you th3_crossed
% always need B' -> A for th_crossed

b_op = (a.*sind(th2)-c.*sind(th4_op))./sind(th3_op); % open
b_cr = (a.*sind(th2)-c.*sind(th4_cr))./sind(th3_cr); % open

%% Velocity Analysis
% Find w4
w4_op = (a.*w2.*cosd(th2-th3_op))./(b_op+c.*cosd(th4_op-th3_op)); % Open = 1
%w4_cr = (a.*w2.*cosd(th2-th3_cr))./(b_cr+c.*cosd(th4_cr-th3_cr)); % Crossed = 2
w4_cr = (-a.*w2.*cosd(th2-th3_cr))./(b_cr-c.*cosd(th4_cr-th3_cr)); % Adjust for + 180 w/ -
%w3_op = w4_op; % if gamma = 90
%w3_cr = w4_cr; % if gamma = 90

% Find bDot, aka vSlip
% Commented out version matches textbook, but not the direction our vector
% is defined in.
bDot_op = (-a.*w2.*sind(th2)+w4_op.*(b_op.*sind(th3_op)+c.*sind(th4_op)))./cosd(th3_op); % Open = 1
%bDot_cr = (-a.*w2.*sind(th2)+w4_cr.*(b_cr.*sind(th3_cr)+c.*sind(th4_cr)))./cosd(th3_cr); % Crossed = 2
bDot_cr = -(-a.*w2.*sind(th2)+w4_cr.*(-b_cr.*sind(th3_cr)+c.*sind(th4_cr)))./cosd(th3_cr); % This one matches practice solution
vSlip_op = bDot_op
vSlip_cr = bDot_cr;
%bDot_angle = th3 or th3-180; (solve graphically, along link 23. Based on th3 and direction of bDot)

% Find vB4 open
vB4_op = c.*w4_op.*(-sind(th4_op)+1j.*cosd(th4_op)); % length/sec
vB4_op_angle = rad2deg(angle(vB4_op))
vB4_op_mag = abs(vB4_op)

% vB4 crossed
vB4_cr = c.*w4_cr.*(-sind(th4_cr)+1j.*cosd(th4_cr));
vB4_cr_angle = rad2deg(angle(vB4_cr));
vB4_cr_mag = abs(vB4_cr);

% vA
vA = a.*w2.*(-sind(th2)+1j.*cosd(th2)); %a.*w2.*1j.*exp(1j.*deg2rad(th2)) % Open = 1
vA_mag = abs(vA)
vA_angle = rad2deg(angle(vA)) % wrt positive x