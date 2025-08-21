function [theta3_1, theta3_2, d_1, d_2] = myCrankSlider3dVectorLoop(a,b,c, theta2)
%% Angle calculator for crank slider (degrees)
% a,b,d = side lengths (a = L1, b = L2,... CW from driving)
% c is the offset (negative is down)
% theta4 is fixed, unchanging
% theta2,3,4 = angles. 2 = btwn link 1&2, 3 btwn 2&3, 4 btwn 1&4
%     Two positions given for each theta based on orientation
% d can change based on left right (negative if left of O2)
% Designed to handle vectors

%% Adjust theta to radians for Matlab
theta2 = theta2.*2*pi/360; % degrees to radians

%% Calculate Thetas, d
theta3_1 = asin((a.*sin(theta2)-c)/b);
theta3_2 = asin(-(a.*sin(theta2)-c)/b) + 180;
d_1 = a.*cos(theta2)-b.*cos(theta3_1);
d_2 = a.*cos(theta2)-b.*cos(theta3_2);

%% Adjust to degrees
theta3_1 = theta3_1.*360./(2.*pi);
theta3_2 = theta3_2.*360./(2.*pi);
end