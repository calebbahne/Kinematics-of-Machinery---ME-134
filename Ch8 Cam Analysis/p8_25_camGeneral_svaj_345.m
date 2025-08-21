% General Case Cam svaj code
% Caleb Bahne
clc; clear; close all;

syms t; % theta, but easier to copy into SW

%% Get Inputs
%T = 15; % cycle time sec
%w = 2*pi/T;
w = 1; % rad/s

% define theta values
th1 = 0;
th2 = 60;
th3 = 100+th2;
th4 = 90+th3; % if 3 segments, never > 360
th5 = 20+th4; % 4 segments
th6 = 30+th5;
th7 = 40+th6;
th8 = 30+th7;
th9 = th8+(360-th8);

%% Set-up b, beta, t
% Calculate b angles
b1 = th2-th1;
b2 = th3-th2;
b3 = th4-th3; % if 3 segments
b4 = th5-th4;
b5 = th6-th5;
b6 = th7-th6;
b7 = th8-th7;
b8 = th9-th8;

% Calculate t = t/beta
t1 = th1/b1; % start of segment 1
t12 = th2/b1; % end of segment 1
t2 = th2/b2; % it's the same as t1                   
t22 = th3/b2;
t3 = th3/b3; % 3 seg
t32 = th4/b3;
t4 = th4/b4; % 4 seg
t42 = th5/b4;
t5 = th5/b5;
t52 = th6/b5;
t6 = th6/b6;
t62 = th7/b6;
t7 = th7/b7;
t72 = th8/b7;
t8 = th8/b8;
t82 = th9/b8;

% Calculate beta (time)
beta1 = b1/rad2deg(w); % deg/(deg/s) %beta1 = (b1/360)*T;
beta2 = b2/rad2deg(w);
beta3 = b3/rad2deg(w);
beta4 = b4/rad2deg(w);
beta5 = b5/rad2deg(w);
beta6 = b6/rad2deg(w);
beta7 = b7/rad2deg(w);
beta8 = b8/rad2deg(w);

%% Segment 1
% Make general matrix to solve for coefficients
A1 = [1, t1, t1^2, t1^3, t1^4, t1^5; % Start
      0, 1/beta1, 2*t1/beta1, 3*t1^2/beta1, 4*t1^3/beta1, 5*t1^4/beta1;
      0, 0, 2/beta1^2, 6*t1/beta1^2, 12*t1^2/beta1^2, 20*t1^3/beta1^2;
      1, t12, t12^2, t12^3, t12^4, t12^5; % End
      0, 1/beta1, 2*t12/beta1, 3*t12^2/beta1, 4*t12^3/beta1, 5*t12^4/beta1;
      0, 0, 2/beta1^2, 6*t12/beta1^2, 12*t12^2/beta1^2, 20*t12^3/beta1^2];

B1 = [0; % s_start              % This is what you edit
      0; % v_start
      0;
      20; % s_end
      0;
      0];

C1 = inv(A1)*B1;

% Position -> Jerk equations
s1 = C1(1)+C1(2)*(t/b1)+C1(3)*(t/b1)^2+C1(4)*(t/b1)^3+C1(5)*(t/b1)^4+C1(6)*(t/b1)^5;
v1 = diff(s1)*b1/beta1;
a1 = diff(v1)*b1/beta1;
j1 = diff(a1)*b1/beta1;

%% Segment 2
% Coefficients
A2 = [1, t2, t2^2, t2^3, t2^4, t2^5; % Start
      0, 1/beta2, 2*t2/beta2, 3*t2^2/beta2, 4*t2^3/beta2, 5*t2^4/beta2;
      0, 0, 2/beta2^2, 6*t2/beta2^2, 12*t2^2/beta2^2, 20*t2^3/beta2^2;
      1, t22, t22^2, t22^3, t22^4, t22^5; % End
      0, 1/beta2, 2*t22/beta2, 3*t22^2/beta2, 4*t22^3/beta2, 5*t22^4/beta2;
      0, 0, 2/beta2^2, 6*t22/beta2^2, 12*t22^2/beta2^2, 20*t22^3/beta2^2];

B2 = [2.5; % s_start, boundary conditions
      0; % v_start
      0;
      2.5; % s_end
      0;
      0];

C2 = inv(A2)*B2;

% Equations
s2 = C2(1)+C2(2)*(t/b2)+C2(3)*(t/b2)^2+C2(4)*(t/b2)^3+C2(5)*(t/b2)^4+C2(6)*(t/b2)^5;
v2 = diff(s2)*(b2)/beta2;
a2 = diff(v2)*(b2)/beta2;
j2 = diff(a2)*(b2)/beta2;

%% Segment 3
% Coefficients
A3 = [1, t3, t3^2, t3^3, t3^4, t3^5; % Start
      0, 1/beta3, 2*t3/beta3, 3*t3^2/beta3, 4*t3^3/beta3, 5*t3^4/beta3;
      0, 0, 2/beta3^2, 6*t3/beta3^2, 12*t3^2/beta3^2, 20*t3^3/beta3^2;
      1, t32, t32^2, t32^3, t32^4, t32^5; % End
      0, 1/beta3, 2*t32/beta3, 3*t32^2/beta3, 4*t32^3/beta3, 5*t32^4/beta3;
      0, 0, 2/beta3^2, 6*t32/beta3^2, 12*t32^2/beta3^2, 20*t32^3/beta3^2];

B3 = [2.5; % s_start, boundary conditions
      0; % v_start
      0;
      1; % s_end
      0;
      0];

C3 = inv(A3)*B3;

% Equations
s3 = C3(1)+C3(2)*(t/b3)+C3(3)*(t/b3)^2+C3(4)*(t/b3)^3+C3(5)*(t/b3)^4+C3(6)*(t/b3)^5;
v3 = diff(s3)*(b3)/beta3;
a3 = diff(v3)*(b3)/beta3;
j3 = diff(a3)*(b3)/beta3;

%% Segment 4
% Coefficients
A4 = [1, t4, t4^2, t4^3, t4^4, t4^5; % Start
      0, 1/beta4, 2*t4/beta4, 3*t4^2/beta4, 4*t4^3/beta4, 5*t4^4/beta4;
      0, 0, 2/beta4^2, 6*t4/beta4^2, 12*t4^2/beta4^2, 20*t4^3/beta4^2;
      1, t42, t42^2, t42^3, t42^4, t42^5; % End
      0, 1/beta4, 2*t42/beta4, 3*t42^2/beta4, 4*t42^3/beta4, 5*t42^4/beta4;
      0, 0, 2/beta4^2, 6*t42/beta4^2, 12*t42^2/beta4^2, 20*t42^3/beta4^2];

B4 = [1; % s_start, boundary conditions
      0; % v_start
      0;
      1; % s_end
      0;
      0];

C4 = inv(A4)*B4;

% Equations
s4 = C4(1)+C4(2)*(t/b4)+C4(3)*(t/b4)^2+C4(4)*(t/b4)^3+C4(5)*(t/b4)^4+C4(6)*(t/b4)^5;
v4 = diff(s4)*(b4)/beta4;
a4 = diff(v4)*(b4)/beta4;
j4 = diff(a4)*(b4)/beta4;

%% Segment 5
% Coefficients
A5 = [1, t5, t5^2, t5^3, t5^4, t5^5; % Start
      0, 1/beta5, 2*t5/beta5, 3*t5^2/beta5, 4*t5^3/beta5, 5*t5^4/beta5;
      0, 0, 2/beta5^2, 6*t5/beta5^2, 12*t5^2/beta5^2, 20*t5^3/beta5^2;
      1, t52, t52^2, t52^3, t52^4, t52^5; % End
      0, 1/beta5, 2*t52/beta5, 3*t52^2/beta5, 4*t52^3/beta5, 5*t52^4/beta5;
      0, 0, 2/beta5^2, 6*t52/beta5^2, 12*t52^2/beta5^2, 20*t52^3/beta5^2];

B5 = [1; % s_start, boundary conditions
      0; % v_start
      0;
      0.5; % s_end
      0;
      0];

C5 = inv(A5)*B5;

% Equations
s5 = C5(1)+C5(2)*(t/b5)+C5(3)*(t/b5)^2+C5(4)*(t/b5)^3+C5(5)*(t/b5)^4+C5(6)*(t/b5)^5;
v5 = diff(s5)*(b5)/beta5;
a5 = diff(v5)*(b5)/beta5;
j5 = diff(a5)*(b5)/beta5;

%% Segment 6
% Coefficients
A6 = [1, t6, t6^2, t6^3, t6^4, t6^5; % Start
      0, 1/beta6, 2*t6/beta6, 3*t6^2/beta6, 4*t6^3/beta6, 5*t6^4/beta6;
      0, 0, 2/beta6^2, 6*t6/beta6^2, 12*t6^2/beta6^2, 20*t6^3/beta6^2;
      1, t62, t62^2, t62^3, t62^4, t62^5; % End
      0, 1/beta6, 2*t62/beta6, 3*t62^2/beta6, 4*t62^3/beta6, 5*t62^4/beta6;
      0, 0, 2/beta6^2, 6*t62/beta6^2, 12*t62^2/beta6^2, 20*t62^3/beta6^2];

B6 = [0.5; % s_start, boundary conditions
      0; % v_start
      0;
      0.5; % s_end
      0;
      0];

C6 = inv(A6)*B6;

% Equations
s6 = C6(1)+C6(2)*(t/b6)+C6(3)*(t/b6)^2+C6(4)*(t/b6)^3+C6(5)*(t/b6)^4+C6(6)*(t/b6)^5;
v6 = diff(s6)*(b6)/beta6;
a6 = diff(v6)*(b6)/beta6;
j6 = diff(a6)*(b6)/beta6;

%% Segment 7
% Coefficients
A7 = [1, t7, t7^2, t7^3, t7^4, t7^5; % Start
      0, 1/beta7, 2*t7/beta7, 3*t7^2/beta7, 4*t7^3/beta7, 5*t7^4/beta7;
      0, 0, 2/beta7^2, 6*t7/beta7^2, 12*t7^2/beta7^2, 20*t7^3/beta7^2;
      1, t72, t72^2, t72^3, t72^4, t72^5; % End
      0, 1/beta7, 2*t72/beta7, 3*t72^2/beta7, 4*t72^3/beta7, 5*t72^4/beta7;
      0, 0, 2/beta7^2, 6*t72/beta7^2, 12*t72^2/beta7^2, 20*t72^3/beta7^2];

B7 = [0.5; % s_start, boundary conditions
      0; % v_start
      0;
      0; % s_end
      0;
      0];

C7 = inv(A7)*B7;

% Equations
s7 = C7(1)+C7(2)*(t/b7)+C7(3)*(t/b7)^2+C7(4)*(t/b7)^3+C7(5)*(t/b7)^4+C7(6)*(t/b7)^5;
v7 = diff(s7)*(b7)/beta7;
a7 = diff(v7)*(b7)/beta7;
j7 = diff(a7)*(b7)/beta7;

%% Segment 8
% Coefficients
A8 = [1, t8, t8^2, t8^3, t8^4, t8^5; % Start
      0, 1/beta8, 2*t8/beta8, 3*t8^2/beta8, 4*t8^3/beta8, 5*t8^4/beta8;
      0, 0, 2/beta8^2, 6*t8/beta8^2, 12*t8^2/beta8^2, 20*t8^3/beta8^2;
      1, t82, t82^2, t82^3, t82^4, t82^5; % End
      0, 1/beta8, 2*t82/beta8, 3*t82^2/beta8, 4*t82^3/beta8, 5*t82^4/beta8;
      0, 0, 2/beta8^2, 6*t82/beta8^2, 12*t82^2/beta8^2, 20*t82^3/beta8^2];

B8 = [0; % s_start, boundary conditions
      0; % v_start
      0;
      0; % s_end
      0;
      0];

C8 = inv(A8)*B8;

% Equations
s8 = C8(1)+C8(2)*(t/b8)+C8(3)*(t/b8)^2+C8(4)*(t/b8)^3+C8(5)*(t/b8)^4+C8(6)*(t/b8)^5;
v8 = diff(s8)*(b8)/beta8;
a8 = diff(v8)*(b8)/beta8;
j8 = diff(a8)*(b8)/beta8;

%% Plot the results
% Displacement
subplot(4,1,1);
fplot(s1, [th1, th2]);
hold on;
%fplot(s2, [th2, th3]);
%fplot(s3, [th3, th4]);
%fplot(s4, [th4, th5]);
%fplot(s5, [th5, th6]);
%fplot(s6, [th6, th7]);
%fplot(s7, [th7, th8]);
%fplot(s8, [th8, th9]);

hold off;
xlabel('Degrees');
ylabel('Displacement');
%title('Displacement');

% Velo
subplot(4,1,2);
fplot(v1, [th1, th2]);
hold on;
%fplot(v2, [th2, th3]);
%fplot(v3, [th3, th4]);
%fplot(v4, [th4, th5]);
%fplot(v5, [th5, th6]);
%fplot(v6, [th6, th7]);
%fplot(v7, [th7, th8]);
%fplot(v8, [th8, th9]);

hold off;
xlabel('Degrees');
ylabel('Velocity');

% Accel
subplot(4,1,3);
fplot(a1, [th1, th2]);
hold on;
%fplot(a2, [th2, th3]);
%fplot(a3, [th3, th4]);
%fplot(a4, [th4, th5]);
%fplot(a5, [th5, th6]);
%fplot(a6, [th6, th7]);
%fplot(a7, [th7, th8]);
%fplot(a8, [th8, th9]);

hold off;
xlabel('Degrees');
ylabel('Acceleration');

% Jerk
subplot(4,1,4);
fplot(j1, [th1, th2]);
hold on;
%fplot(j2, [th2, th3]);
%fplot(j3, [th3, th4]);
%fplot(j4, [th4, th5]);
%fplot(j5, [th5, th6]);
%fplot(j6, [th6, th7]);
%fplot(j7, [th7, th8]);
%fplot(j8, [th8, th9]);

hold off;
xlabel('Degrees');
ylabel('Jerk');

%% Knife Faced Follower
% Inputs
ro = 1; % base circle
e = 0; % eccentricity

% Outputs
So = sqrt(ro^2-e^2);
%{
x1 = (So+s1)*cosd(t)-e*sind(t)
y1 = (So+s1)*sind(t)+e*cosd(t);
x2 = (So+s2)*cosd(t)-e*sind(t)
y2 = (So+s2)*sind(t)+e*cosd(t);
x3 = (So+s3)*cosd(t)-e*sind(t);
y3 = (So+s3)*sind(t)+e*cosd(t);
x4 = (So+s4)*cosd(t)-e*sind(t);
y4 = (So+s4)*sind(t)+e*cosd(t);
x5 = (So+s5)*cosd(t)-e*sind(t);
y5 = (So+s5)*sind(t)+e*cosd(t);
x6 = (So+s6)*cosd(t)-e*sind(t);
y6 = (So+s6)*sind(t)+e*cosd(t);
x7 = (So+s7)*cosd(t)-e*sind(t);
y7 = (So+s7)*sind(t)+e*cosd(t);
x8 = (So+s8)*cosd(t)-e*sind(t);
y8 = (So+s8)*sind(t)+e*cosd(t);

% Plot the results
figure;
fplot(x1,y1,[th1, th2]);
hold on;
fplot(x2,y2,[th2, th3]);
fplot(x3,y3,[th3, th4]);
fplot(x4,y4,[th4, th5]);
fplot(x5,y5,[th5, th6]);
fplot(x6,y6,[th6, th7]);
fplot(x7,y7,[th7, th8]);
fplot(x8,y8,[th8, th9]);
%}