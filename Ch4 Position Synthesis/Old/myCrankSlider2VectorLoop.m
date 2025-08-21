function [theta2_1, theta2_2] = myCrankSlider2VectorLoop(a,b,c,d)
%% Angle theta2 calculator for crank slider (degrees)
% a,b,d = side lengths (a = L1, b = L2,... CW from driving)
% c is the offset (negative is down)
% theta4 is fixed, unchanging
% theta2,3,4 = angles. 2 = btwn link 1&2, 3 btwn 2&3, 4 btwn 1&4
%     Two positions given for each theta based on orientation
% d can change based on left right (negative if left of O2)
% Designed to handle vectors

%% Adjust theta to radians for Matlab
%theta2 = theta2.*2*pi/360; % degrees to radians

%% Calculate theta2
% Calculate K values
K1 = a.^2-b.^2+c.^2+d.^2;
K2 = -2.*a.*c;
K3 = -2.*a.*d;

% Calculate A-C
A = K1-K3;
B = 2.*K2;
C = K1+K3;

% Calculate theta2
theta2_1 = 2.*atan((-B+sqrt(B.^2-4.*A.*C))/(2.*A));
theta2_2 = 2.*atan((-B-sqrt(B.^2-4.*A.*C))/(2.*A));

%% Adjust to degrees
theta2_1 = theta2_1./2./pi.*360;
theta2_2 = theta2_2./2./pi.*360;
end