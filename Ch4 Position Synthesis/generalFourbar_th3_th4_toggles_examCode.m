% General fourbar th3 th4 calculator
% Caleb Bahne

%%
% *Calculates th4 and th3 for a general fourbar mechanism.*

% User Inputs: side lengths, theta 2
clc; clear;

%%
% *Get user input*
a = 116; % L2
b = 108; % L3
c = 110; % L4
d = 174; % L1
th2 = [25,37+25]; %1-2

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
th4_1 = 2*atand(((-B+sqrt(B.^2-4*A.*C))./(2*A))) % Crossed+: coupler (L3) above X
th4_2 = 2*atand(((-B-sqrt(B.^2-4*A.*C))./(2*A))) % Open-: coupler below x axis
% th4 at joint between links 1 and 4

th3_1 = 2*atand((-E+sqrt(E.^2-4*D.*F))./(2.*D)) % Crossed+
th3_2 = 2*atand((-E-sqrt(E.^2-4*D.*F))./(2.*D)) % Open-
% th3 at joint between links 2 and 3


%% 
%{
% Optional: Calculate the transmission angle
th_trans1 = abs(th3_1-th4_1); % Crossed
th_trans2 = abs(th3_2-th4_2); % Open

if th_trans1 < 90 % Crossed
    mu1 = th_trans1 
else
    mu1 = 180-th_trans1
end

if th_trans2 < 90 % Open
    mu2 = th_trans2 
else
    mu2 = 180-th_trans2
end
%}

