% Inverted crank-slider velo calculator
% Caleb Bahne

%%
% Position: Solves for th4, th3, b of an inverted crank slider
% Velo: Solves for vA, vB4, w3, w4, vSlip, bDot
% Accel: 

% Given a,c,d,th2.
% th3 over the top, gamma to left of th4
% Know th3 = th4 + gamma.
clear; clc;

%% User Inputs
a = 2;
c = 4;
d = 6;
th2 = 30;
gamma = 90; % between L4 extension and L3
w2 = 10;
alph2 = -25;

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
th3_cr = th4_cr+gamma+180; % the +180 is necessary to get you th3_crossed
% We + 180 bc direction
% always need B' -> A for th_crossed

b_op = (a.*sind(th2)-c.*sind(th4_op))./sind(th3_op); % open
b_cr = (a.*sind(th2)-c.*sind(th4_cr))./sind(th3_cr); % crossed

%% Velocity Analysis
% Find w4
w4_op = (a.*w2.*cosd(th2-th3_op))./(b_op+c.*cosd(th4_op-th3_op)); % Open = 1
w4_cr = (a.*w2.*cosd(th2-th3_cr))./(b_cr-c.*cosd(th4_cr-th3_cr)); % Don't need to Adjust for + 180 w/ -
w3_op = w4_op;
w3_cr = w4_cr; % if gamma = 90?

% Find bDot, aka vSlip
% Commented out version matches textbook, but not the direction our vector
% is defined in.
bDot_op = (-a.*w2.*sind(th2)+w4_op.*(b_op.*sind(th3_op)+c.*sind(th4_op)))./cosd(th3_op); % Open = 1
bDot_cr = (-a.*w2.*sind(th2)+w4_cr.*(b_cr.*sind(th3_cr)+c.*sind(th4_cr)))./cosd(th3_cr); % Crossed = 2
%bDot_cr = -(-a.*w2.*sind(th2)+w4_cr.*(-b_cr.*sind(th3_cr)+c.*sind(th4_cr)))./cosd(th3_cr); % This one matches practice solution
vSlip_op = bDot_op;
vSlip_cr = bDot_cr;
%bDot_angle = th3 or th3-180; (solve graphically, along link 23. Based on th3 and direction of bDot)

% Find vB4 open
vB4_op = c.*w4_op.*(-sind(th4_op)+1j.*cosd(th4_op)); % length/sec
vB4_op_angle = rad2deg(angle(vB4_op));
vB4_op_mag = abs(vB4_op);

% vB4 crossed
vB4_cr = c.*w4_cr.*(-sind(th4_cr)+1j.*cosd(th4_cr));
vB4_cr_angle = rad2deg(angle(vB4_cr));
vB4_cr_mag = abs(vB4_cr);

% vA
vA = a.*w2.*(-sind(th2)+1j.*cosd(th2)); %a.*w2.*1j.*exp(1j.*deg2rad(th2)) % Open = 1
vA_mag = abs(vA);
vA_angle = rad2deg(angle(vA)); % wrt positive x

%% Acceleration
% Angular acceleration
alph4_op = (a.*(alph2.*cosd(th3_op-th2)+w2.^2.*sind(th3_op-th2))+c.*w4_op.^2.*sind(th4_op-th3_op)-2.*bDot_op.*w3_op)./(b_op+c.*cosd(th3_op-th4_op));
alph4_cr = (a.*(alph2.*cosd(th3_cr-th2)+w2.^2.*sind(th3_cr-th2))+c.*w4_cr.^2.*sind(th4_cr-th3_cr)-2.*bDot_cr.*w3_cr)./(b_cr+c.*cosd(th3_cr-th4_cr));

alph3_op = alph4_op;
alph3_cr = alph4_cr;

% bDoDot = ASlip
bDoDot_op = -(a.*w2.^2.*(b_op.*cosd(th3_op-th2)+c.*cosd(th4_op-th2))+a.*alph2.*(b_op.*sind(th2-th3_op)-c.*sind(th4_op-th2))+2.*bDot_op.*c.*w4_op.*sind(th4_op-th3_op)-w4_op.^2.*(b_op.^2+c.^2+2.*b_op.*c.*cosd(th4_op-th3_op)))./(b_op+c.*cosd(th4_op-th3_op));
bDoDot_cr = -(a.*w2.^2.*(b_cr.*cosd(th3_cr-th2)+c.*cosd(th4_cr-th2))+a.*alph2.*(b_cr.*sind(th2-th3_cr)-c.*sind(th4_cr-th2))+2.*bDot_cr.*c.*w4_cr.*sind(th4_cr-th3_cr)-w4_cr.^2.*(b_cr.^2+c.^2+2.*b_cr.*c.*cosd(th4_cr-th3_cr)))./(b_cr+c.*cosd(th4_cr-th3_cr));
ASlip_op_mag = bDoDot_op;
ASlip_op_ang = th3_op;
ASlip_cr_mag = bDoDot_cr;
ASlip_cr_ang = th3_cr;

% Linear accelerations
% Point A
AA = a.*alph2.*(-sind(th2)+1j.*cosd(th2))-a.*w2.^2.*(cosd(th2)+1j.*sind(th2));
AA_mag = abs(AA);
AA_ang = rad2deg(angle(AA));


% Point B wrt A
ABA_op = b_op.*alph3_op.*(sind(th3_op)-1j.*cosd(th3_op))+b_op.*w3_op.^2.*(cosd(th3_op)+1j.*sind(th3_op)) + 2.*bDot_op.*w3_op.*(sind(th3_op)-1j.*cosd(th3_op))-bDoDot_op.*(cosd(th3_op)+1j.*sind(th3_op));
ABA_op_mag = abs(ABA_op);
ABA_op_ang = rad2deg(angle(ABA_op));

ABA_cr = b_cr.*alph3_cr.*(sind(th3_cr)-1j.*cosd(th3_cr))+b_cr.*w3_cr.^2.*(cosd(th3_cr)+1j.*sind(th3_cr)) + 2.*bDot_cr.*w3_cr.*(sind(th3_cr)-1j.*cosd(th3_cr))-bDoDot_cr.*(cosd(th3_cr)+1j.*sind(th3_cr));
ABA_cr_mag = abs(ABA_cr);
ABA_cr_ang = rad2deg(angle(ABA_cr));

% Point B
AB_op = -c.*alph4_op.*(sind(th4_op)-1j.*cosd(th4_op))-c.*w4_op.^2.*(cosd(th4_op)+1j.*sind(th4_op));
AB_op_mag = abs(AB_op);
AB_op_ang = rad2deg(angle(AB_op));

AB_cr = -c.*alph4_cr.*(sind(th4_cr)-1j.*cosd(th4_cr))-c.*w4_cr.^2.*(cosd(th4_cr)+1j.*sind(th4_cr));
AB_cr_mag = abs(AB_cr);
AB_cr_ang = rad2deg(angle(AB_cr));