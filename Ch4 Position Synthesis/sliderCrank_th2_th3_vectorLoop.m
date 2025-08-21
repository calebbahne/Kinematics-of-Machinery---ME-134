% Slider-crank th2 th3 calculator
% Caleb Bahne

%%
% *Angle theta2 calculator for slider-crank (slider = input)*

% a,b,d = side lengths (L2,3,1
% c is the offset (negative is down).
% th4 is fixed.

% th3 goes over the top (vector directed B -> A)
% d can change based on left right (negative if left of O2).
clc; clear;

%% 
% *User Inputs*
a = 3;
b = 8;
c = 2; % Offset +/-
d = 8;
% th4 given (90?)
% slider right -> open (+180), but slider left... -> crossed, remove +180

%%
% *Calculate th2*

% Check the TDC and BDC positions (top dead center, bottom dc)
BDC = b-a;
TDC = b+a;
if d == BDC | d == TDC
    fprintf('TDC or BDC position; check b +- a\n'); % Possibly flat, switch pos
end

% Calculate K values
K1 = a.^2-b.^2+c.^2+d.^2;
K2 = -2.*a.*c;
K3 = -2.*a.*d;

% Calculate A-C
A = K1-K3;
B = 2.*K2;
C = K1+K3;

% Calculate th2
th2_1 = 2.*atand((-B+sqrt(B.^2-4.*A.*C))/(2.*A)) % open
th2_2 = 2.*atand((-B-sqrt(B.^2-4.*A.*C))/(2.*A)) % crossed

%% 
% *Calculate Theta3, d*

% must use the open formula (+180) if the slider starts to the right of x=0
% slider left need closed (remove +180)
th3_1 = asind(-(a.*sind(th2_1)-c)/b) + 180 % (d = pos, slider on right)
th3_2 = asind(-(a.*sind(th2_2)-c)/b) + 180 % must use open form (crossed?)

% Optional, often not asked for in the problem
% Double check d (should be equal to the original d)
d_check1 = a.*cosd(th2_1)-b.*cosd(th3_1); % crossed: coupler down
d_check2 = a.*cosd(th2_2)-b.*cosd(th3_2); % open: coupler up