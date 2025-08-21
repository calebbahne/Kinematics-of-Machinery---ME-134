% Transmission angle calculator when a and b are toggled
% Caleb Bahne

%% 
% *Solves for minimum transmission angles mu1 and mu2 between links 3 and 4*
% Happens when links 2 and 3 are collinear
clc; clear;

% Given a, b, c, d
a = 2;
b = 6;
c = 4;
d = 7;

% Mu the same whether above or below the x axis. Symmetric
mu = acosd(((a+b)^2+c^2-d^2)/(2*c*(a+b)))
