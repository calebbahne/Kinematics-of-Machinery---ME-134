% General fourbar th3 th4 calculator
% Caleb Bahne

%%
% *Calculates th4 and th3 for a general fourbar mechanism.*

% User Inputs: side lengths, theta 2
clc; clear;

%%
% Position
a = 1;
b = 2.06;
c = 2.33;
d = 2.22;
th2 = -50.5346;
w2 = -2*pi; % rad/sec (+ = CCW)
alph2 = 0; % rad/sec^2 (+ = CCW) 

%Additional Position
thPA = 31; % angle between P and A
p = 3.06; % distance from A to P on link 3
delta = 26; % Angle between GCS and LCS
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
th4_cr = 2*atand(((-B+sqrt(B.^2-4*A.*C))./(2*A))) % Crossed+: coupler (L3) above X 1
th4_op = 2*atand(((-B-sqrt(B.^2-4*A.*C))./(2*A))) % Open-: coupler below x axis
% th4 at joint between links 1 and 4

th3_cr = 2*atand((-E+sqrt(E.^2-4*D.*F))./(2.*D)) % Crossed+
th3_op = 2*atand((-E-sqrt(E.^2-4*D.*F))./(2.*D)) % Open-
% th3 at joint between links 2 and 3


%% 
%{
% Optional: Calculate the transmission angle
th_transCr = abs(th3_cr-th4_cr); % Crossed
th_transOp = abs(th3_op-th4_op); % Open

if th_transCr < 90 % Crossed
    muCr = th_transCr 
else
    muCr = 180-th_transCr
end

if th_transOp < 90 % Open
    muOp = th_transOp 
else
    muOp = 180-th_transOp
end
%}

