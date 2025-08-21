% Inverted crank-slider th4 b calculator 
% Caleb Bahne

%%
% *Solves for th4, th3, b of an inverted crank slider*

% Given a,c,d,th2.
% th3 over the top, gamma to left of th4
% Know th3 = th4 + gamma.
clear; clc;

%%
% *User Inputs*
a = 4;
c = 2;
d = 8;
th2 = 75;
gamma = 30; % between L4 extension and L3

%% 
% *Solve for th4, th3, b*

% Find PQR
P = a.*sind(th2).*sind(gamma)+(a.*cosd(th2)-d).*cosd(gamma);
Q = -a*sind(th2).*cosd(gamma)+(a.*cosd(th2)-d).*sind(gamma);
R = -c.*sind(gamma);

% Find STU
S = R-Q;
T = 2*P;
U = Q+R;

% Find th4 and b
th4_1 = 2.*atand((-T+sqrt(T.^2-4.*S.*U))./(2.*S)) % open
th4_2 = 2.*atand((-T-sqrt(T.^2-4.*S.*U))./(2*S)) % crossed

th3_1 = th4_1+gamma % open
th3_2 = th4_2+gamma +180 % the +180 is necessary to get you th3_crossed
% always need B' -> A for th_crossed

b_1 = (a.*sind(th2)-c.*sind(th4_1))./sind(th3_1)
b_2 = (a.*sind(th2)-c.*sind(th4_2))./sind(th3_2)