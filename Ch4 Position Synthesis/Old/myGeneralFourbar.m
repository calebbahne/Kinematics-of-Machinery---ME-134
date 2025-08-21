% calculates th4 and th3 for a general fourbar mechanism
clc;

%% User Inputs: side lengths, theta 2
a = 40; % L2
b = 120;
c = 80;
d = 100; % L1
th2 = 40;

%% SOlve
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
D = cosd(th2)-K1+K4.*cosd(th2)+K5;
E = -2.*sind(th2);
F = K1+(K4-1).*cosd(th2)+K5;

% Calculate theta values
th4_1 = 2*atand(((-B+sqrt(B.^2-4*A.*C))/(2*A))) % Crossed+
th4_2 = 2*atand(((-B-sqrt(B.^2-4*A.*C))/(2*A))) % Open-

th3_1 = 2*atand((-E+sqrt(E.^2-4*D.*F))./(2.*D)) % Crossed+
th3_2 = 2*atand((-E-sqrt(E.^2-4*D.*F))./(2.*D)) % Open-