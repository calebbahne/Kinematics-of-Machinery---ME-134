% Toggle position th2_tog calculator
% Caleb Bahne

%%
% Calculates th2 for two toggle positions of mu (btwn 34)
% Apply when non-Grashof: L2 will have toggles
% Happens when mu = 0 or 180 degrees
clc; clear;

% Given a, b, c, d
a = 116;
b = 108;
c = 110;
d = 174;

% Calculate th2, btwn 0 and 180

%th2_togInv = acosd((a^2+d^2-b^2-c^2)/(2*a*d)+(b*c)/(a*d)) 
% Invalid bc acosd(>1) -> imaginary

th2_tog2 = acosd((a^2+d^2-b^2-c^2)/(2*a*d)-(b*c)/(a*d))
th2_tog1 = -th2_tog2

% th2 can vary between th2_tog1 and 2, which are symmetric about the x axis

