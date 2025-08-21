function [theta3_1, theta3_2, theta4_1, theta4_2] = myFourbarVectorLoop(a,b,c,d,theta2)
%% Angle calculator for fourbar (degrees)
% a,b,c,d = side lengths (a = L1, b = L2,... CW from driving)
% theta2,3,4 = angles. 2 = btwn link 1&2, 3 btwn 2&3, 4 btwn 1&4
%     Two positions given for each theta based on orientation
% Uses the fourbar vector loop method
% Designed to handle vectors

%% Adjust theta to radians for Matlab
theta2 = theta2.*2*pi/360; % degrees to radians

%% Calculate theta4
% Calculate K1-3
k1 = d./a;
k2 = d./c;
k3 = (a.^2-b.^2+c.^2+d.^2)./(2.*a.*c);

% Calculate A-D
A = cos(theta2)-k1-k2.*cos(theta2)+k3;
B = -2*sin(theta2);
C = k1-(k2+1).*cos(theta2)+k3;

% Calculate theta4
theta4_1 = 2*atan(((-B+sqrt(B.^2-4*A.*C))/(2*A))); % use atand
theta4_2 = 2*atan(((-B-sqrt(B.^2-4*A.*C))/(2*A)));

% Adjust to degrees
theta4_1 = theta4_1.*360./(2*pi);
theta4_2 = theta4_2.*360./(2*pi);

%% Calculate theta3
% Calculate K4-5
k4 = d./b;
k5 = (c.^2-a.^2-b.^2-d.^2)./(2.*a.*b);

% Calculate D-F
D = cos(theta2)-k1+k4.*cos(theta2)+k5;
E = -2.*sin(theta2);
F = k1+(k4-1).*cos(theta2)+k5;

% Calculate theta3
theta3_1 = 2*atan((-E+sqrt(E.^2-4*D.*F))./(2.*D));
theta3_2 = 2*atan((-E-sqrt(E.^2-4*D.*F))./(2.*D));

% Adjust to degrees
theta3_1 = theta3_1.*360./(2.*pi);
theta3_2 = theta3_2.*360./(2.*pi);

end