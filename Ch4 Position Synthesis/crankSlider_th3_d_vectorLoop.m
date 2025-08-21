%% crank-slider th3 calculator
% Caleb Bahne

%%
% *Angle calculator for th3 and d of crank slider (degrees)*

% a,b,d = side lengths (a = L2, b = L3,... CW from driving)
% c is the offset (negative is down)
% th4 is fixed, unchanging

% th3 over the top (vector B -> A)
% d can change based on left right (negative if left of O2)
clc; clear;

%%
% *User Inputs*
a = 2; % L2     
b = 6;
c = -3;      % offset above(+)/below (-) O2
th2 = 60;

%% 
% *Calculate Theta3 (over the top*)
th3_1 = asind((a.*sind(th2)-c)/b) % crossed (d = pos, slider on right of O2)
th3_2 = asind(-(a.*sind(th2)-c)/b) + 180 % open (d = neg, slider on left)

% Calculate d
d_1 = a.*cosd(th2)-b.*cosd(th3_1) % crossed (left of O2)
d_2 = a.*cosd(th2)-b.*cosd(th3_2) % open (right of O2)