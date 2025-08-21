% Ch 9 Gear Dimensions
% Caleb Bahne

clear; clc; close all;

% Calculate minimum number of pinion teeth
m = 2; % Gear ratio
p_a = 20; % pressure angle, degrees
k = 1; % 0.8 for stub, 1 f3or full depth
NP_min = ceil(2*k/((1+2*m)*sind(p_a)^2)*(m+sqrt(m^2+(1+2*m)*sind(p_a)^2)))

% Diametrical Pitch
d = 25.4;
N = NP_min;
P = N/d;
P_c = pi*d/N; % Circ pitch (arc length btwn pitch points)