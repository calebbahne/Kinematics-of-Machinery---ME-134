% P4-18 Velocity Calculator
% Caleb Bahne

% Calculates w3, vB, vC for problem 4-18 slider triangle
clc; clear;

%%
% User inputs
f = 1.8;
g = 1.44;
th2 = 128;
th3 = 59;
th5 = 128-49;
vA = -10;

%%
% Calculate a and b
b = f*sind(th2)/sind(th3);
a = b*cosd(th3)-f*cosd(th2);
th4 = atand(g*sind(th5)/(a+g*cosd(th5)));
h = g*sind(th5)/sind(th4);

%%
% Calculate velocities
w3 = vA/(f*sind(th2)+f*cosd(th2)/tand(th3))
vB_mag = f*w3*cosd(th2)/sind(th3)
vB_ang = th3
% vC = vA + vCA
vCx = vA-w3*g*cosd(90-th5);
vCy = w3*g*sind(90-th5);
vC = vCx + 1j*vCy;
vC_mag = abs(vC)
vC_ang = rad2deg(angle(vC))
