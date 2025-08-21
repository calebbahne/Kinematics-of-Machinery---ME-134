% P8-43
% Caleb Bahne
clc; clear; close all;

syms t; % theta, but easier to copy into SW

%% Get Inputs
T = 3; % cycle time sec
w = 2*pi/T;
%w = 2*pi; % rad/s

% define theta values
th1 = 0;
th2 = 240;
th3 = 360;

%% Set-up b, beta, t
% Calculate b angles
b1 = th2-th1;
b2 = th3-th2;

% Calculate beta (time)
beta1 = b1/rad2deg(w); % deg/(deg/s) %beta1 = (b1/360)*T;
beta2 = b2/rad2deg(w);

% Segment 1
s1 = 200*(t/b1);
v1 = diff(s1)*b1/beta1;
a1 = diff(v1)*b1/beta1;
j1 = diff(a1)*b1/beta1;

% Segment 2
A2 = [1 1 1; 3 4 5; 6 12 20];
B2 = [-300; 0; 0;];
C2 = A2\B2;

s2 = 200+100*((t-th2)/b2)+0*(t/b2)^2+C2(1)*((t-th2)/b2)^3+C2(2)*((t-th2)/b2)^4+C2(3)*((t-th2)/b2)^5;
v2 = diff(s2)*(b2)/beta2;
a2 = diff(v2)*(b2)/beta2;
j2 = diff(a2)*(b2)/beta2;

%% Plot the results
% Displacement
subplot(4,1,1);
fplot(s1, [th1, th2]);
hold on;
fplot(s2, [th2, th3]);

hold off;
xlabel('Degrees');
ylabel('Displacement');
%title('Displacement');

% Velo
subplot(4,1,2);
fplot(v1, [th1, th2]);
hold on;
fplot(v2, [th2, th3]);

hold off;
xlabel('Degrees');
ylabel('Velocity');

% Accel
subplot(4,1,3);
fplot(a1, [th1, th2]);
hold on;
fplot(a2, [th2, th3]);

hold off;
xlabel('Degrees');
ylabel('Acceleration');

% Jerk
subplot(4,1,4);
fplot(j1, [th1, th2]);
hold on;
fplot(j2, [th2, th3]);

%% Knife Faced Follower
% Inputs
ro = 200; % base circle
e = 0; % eccentricity

% Outputs
So = sqrt(ro^2-e^2);
x1 = (So+s1)*cosd(t)-e*sind(t);
y1 = (So+s1)*sind(t)+e*cosd(t);
x2 = (So+s2)*cosd(t)-e*sind(t);
y2 = (So+s2)*sind(t)+e*cosd(t);

% Plot the results
figure;
fplot(x1,y1,[th1, th2]);
hold on;
fplot(x2,y2,[th2, th3]);