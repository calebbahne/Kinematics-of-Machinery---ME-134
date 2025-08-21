% General fourbar th3 th4 calculator, applied to P4-18
% Caleb Bahne

%%
% *Calculates th4, th3, mu for a general fourbar mechanism.*
% Prints theta wrt global

% User Inputs: side lengths, theta 2
clc; clear;

%%
% *Get user input*
a = 40; % L2
b = 96; % L3
c = 122; % L4
d = 162; % L1
th2 = 0:1:360; %1-2
delta = -25; % Angle between GCS and LCS
% open or closed adjusted later

%%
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
th4_1 = 2*atand(((-B+sqrt(B.^2-4*A.*C))./(2*A))); % Crossed+: coupler (L3) above X
th4_2 = 2*atand(((-B-sqrt(B.^2-4*A.*C))./(2*A))); % Open-: coupler below x axis
% th4 at joint between links 1 and 4

th3_1 = 2*atand((-E+sqrt(E.^2-4*D.*F))./(2.*D)); % Crossed+
th3_2 = 2*atand((-E-sqrt(E.^2-4*D.*F))./(2.*D)); % Open-
% th3 at joint between links 2 and 3

%% 
% Calculate the transmission angle
th_trans1 = abs(th3_1-th4_1); % Crossed
th_trans2 = abs(th3_2-th4_2); % Open

mu1 = th_trans1;
mu2 = th_trans2;

% If mu >= 90, make mu less than 90
mu1(th_trans1 >= 90) = 180 - th_trans1(th_trans1 >= 90);
mu2(th_trans2 >= 90) = 180 - th_trans2(th_trans2 >= 90);

%%
% Plot the results
plot(th2+delta, th3_2+delta); % open
hold on;
plot(th2+delta, th4_2+delta);
plot(th2+delta,mu2+delta);
title('Angles wrt th2 (GCS)');
xlabel('Angle of th2 (deg)');
ylabel('Angle (deg)');
legend('th3', 'th4', 'mu');
grid on;
hold off;
