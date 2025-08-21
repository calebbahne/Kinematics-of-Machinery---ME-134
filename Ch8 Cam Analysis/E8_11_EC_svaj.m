% Example 8.11
clc; clear; close all;

syms th;

% Segment 1
b1 = 30;
t1 = b1/360; % sec

A1 = [2 3; 2 6];
B1 = [0.8333; 0];
C1 = inv(A1)*B1;

s1 = C1(1).*(th/b1).^2+C1(2).*(th/b1).^3;
v1 = diff(s1)*b1/t1;
a1 = diff(v1)*b1/t1;
j1 = diff(a1)*b1/t1;

% Segment 2
b2 = 210;
t2 = (b2-b1)/360;

s2 = subs(s1,th,b1)+5*((th-b1)/(b2-b1));
v2 = diff(s2)*(b2-b1)/t2;
a2 = diff(v2)*(b2-b1)/t2;
j2 = diff(a2)*(b2-b1)/t2;

% Segment 3
b3 = 240;
t3 = (b3-b2)/360;

s3 = subs(s2,th,b2)+0.8333*((th-b2)/(b3-b2))-0.2777*((th-b2)/(b3-b2))^3;

v3 = diff(s3)*(b3-b2)/t3;
a3 = diff(v3)*(b3-b2)/t3;
j3 = diff(a3)*(b3-b2)/t3;

% Segment 4
b4 = 360;
t4 = (b4-b3)/360;

A4 = [1 1 1; 3 4 5; 6 12 20];
B4 = [7.219; 26.66; 26.66*2];
C4 = inv(A4)*B4;

s4 = subs(s3,th,b3)-13.33*((th-b3)/(b4-b3))^2+C4(1)*((th-b3)/(b4-b3))^3+C4(2)*((th-b3)/(b4-b3))^4+ C4(3)*((th-b3)/(b4-b3))^5;

v4 = diff(s4)*(b4-b3)/t4;
a4 = diff(v4)*(b4-b3)/t4;
j4 = diff(a4)*(b4-b3)/t4;

% Displacement
figure;
subplot(4,1,1);
hold on;
fplot(s1, [0, b1]);
fplot(s2, [b1, b2]);
fplot(s3, [b2, b3]);
fplot(s4, [b3, b4]);

hold off;
xlabel('Degrees');
ylabel('Displacement');

% Velo
subplot(4,1,2);
hold on;
fplot(v1, [0, b1]);
fplot(v2, [b1, b2]);
fplot(v3, [b2, b3]);
fplot(v4, [b3, b4]);

hold off;
xlabel('Degrees');
ylabel('Velocity');

% Accel
subplot(4,1,3);
hold on;
fplot(a1, [0, b1]);
fplot(a2, [b1, b2]);
fplot(a3, [b2, b3]);
fplot(a4, [b3, b4]);

hold off;
xlabel('Degrees');
ylabel('Acceleration');

% Jerk
subplot(4,1,4);
hold on;
fplot(j1, [0, b1]);
fplot(j2, [b1, b2]);
fplot(j3, [b2, b3]);
fplot(j4, [b3, b4]);

hold off;
xlabel('Degrees');
ylabel('Jerk');

