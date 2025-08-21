% P8-11 Four Dwell Cam Problem
% HW6 Caleb Bahne
clear; clc; close all;

w = 0.41888; % rad/s
syms th; % deg

% Define beta values (degrees)
b1 = 40; % rise
b2 = 100; % dwell
b3 = 90; % fall
b4 = 20; % dwell
b5 = 30; % fall
b6 = 40; % dwell
b7 = 30; % fall
b8 = 10; % dwell

% Determine times to rotate each beta
t1 = b1/rad2deg(w);
t2 = b2/rad2deg(w);
t3 = b3/rad2deg(w);
t4 = b4/rad2deg(w);
t5 = b5/rad2deg(w);
t6 = b6/rad2deg(w);
t7 = b7/rad2deg(w);

% Define heights for rises and falls
h1 = 2.5;
h3 = -1.5;
h5 = -0.5;
h7 = -0.5;

% Segment 1
s1 = 0 + h1*(10*((th-0)/b1)^3-15*((th-0)/b1)^4+6*((th-0)/b1)^5);
v1 = diff(s1)*b1/t1;
a1 = diff(v1)*b1/t1;
j1 = diff(a1)*b1/t1;

% Segment 2
s2 = 2.5;
v2 = diff(s2)*(b2-b1)/t2;
a2 = diff(v2)*(b2-b1)/t2;
j2 = diff(a2)*(b2-b1)/t2;

% Segment 3
s3 = subs(s2,th,b2) + 

% Plot Displacement
figure;
subplot(4,1,1);
hold on;
fplot(s1, [0, b1]);
fplot(s2, [b1, b2]);
%fplot(s3, [b2, b3]);
%fplot(s4, [b3, b4]);

hold off;
xlabel('Degrees');
ylabel('Displacement');