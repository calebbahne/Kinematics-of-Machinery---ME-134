%% Angle theta2 calculator for slider-crank (degrees) (crank = output)
% a,b,d = side lengths (a = L1, b = L2,... CW from driving)
% c is the offset (negative is down)
% theta4 is fixed, unchanging
% theta2,3,4 = angles. 2 = btwn link 1&2, 3 btwn 2&3, 4 btwn 1&4
%     Two positions given for each theta based on orientation
% d can change based on left right (negative if left of O2)
% Designed to handle vectors
clc; clear;
%% User Inputs
a = 40;
b = 120;
c = -20;
d = 100;

%% Calculate theta2
% Check the TDC and BDC positions (top dead center, bottom dc)
BDC = b-a;
TDC = b+a;
if d == BDC | d == TDC
    fprintf('TDC or BDC position; check b +- a\n'); % Flat, switch pos
    return;
end

% Calculate K values
K1 = a.^2-b.^2+c.^2+d.^2;
K2 = -2.*a.*c;
K3 = -2.*a.*d;

% Calculate A-C
A = K1-K3;
B = 2.*K2;
C = K1+K3;

% Calculate theta2
th2_1 = 2.*atand((-B+sqrt(B.^2-4.*A.*C))/(2.*A))
th2_2 = 2.*atand((-B-sqrt(B.^2-4.*A.*C))/(2.*A))