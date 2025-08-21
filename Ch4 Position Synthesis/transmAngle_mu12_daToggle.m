% Transmission angle calculator when a and d are toggled
% Caleb Bahne

%% 
% *Solves for minimum transmission angles mu1 and mu2 between links 3 and 4*
% Happens when links 2 and 1 are collinear
% General fourbar
clc; clear;

% Given a, b, c, d
a = 116;
b = 108;
c = 110;
d = 174;
% gamma = angle between 3 and 4

% Overlapped case: OA overlaps OO
mu1 = acosd((b^2+c^2-(b-a)^2)/(2*b*c))

% Extended case: OA extended from OO
mu2 = 180 - mu1    
