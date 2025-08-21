% Example 8.11
clc; clear; close all;

syms th;
w = 2*pi; % rad/s
%T = 1; % cycle time

% define theta values
th1 = 0;
th2 = 180;
th3 = 360;

% Calculate b angles
b1 = th2-th1;
b2 = th3-th2;

% Calculate t = th/beta
t1 = th1/b1; % start of segment 1
t12 = th2/b1; % end of segment 1
t2 = th2/b2; % it's the same as t1                   % Double check this!!!! th2/b2
t22 = th3/b2;                                          %th3/b2

% Calculate beta (time)
beta1 = b1/rad2deg(w); % deg/(deg/s)
beta2 = b2/rad2deg(w);
%beta1 = (b1/360)*T;

% Make general matrix to solve for coefficients
% Segment 1
A1 = [1, t1, t1^2, t1^3, t1^4, t1^5; % Start
      0, 1/beta1, 2*t1/beta1, 3*t1^2/beta1, 4*t1^3/beta1, 5*t1^4/beta1;
      0, 0, 2/beta1^2, 6*t1/beta1^2, 12*t1^2/beta1^2, 20*t1^3/beta1^2;
      1, t12, t12^2, t12^3, t12^4, t12^5; % End
      0, 1/beta1, 2*t12/beta1, 3*t12^2/beta1, 4*t12^3/beta1, 5*t12^4/beta1;
      0, 0, 2/beta1^2, 6*t12/beta1^2, 12*t12^2/beta1^2, 20*t12^3/beta1^2];
B1 = [0; % s_start
      10; % v_start
      0;
      5; % s_end
      10;
      0];
C1 = inv(A1)*B1;

s1 = C1(1)+C1(2)*(th/b1)+C1(3)*(th/b1)^2+C1(4)*(th/b1)^3+C1(5)*(th/b1)^4+C1(6)*(th/b1)^5;
v1 = diff(s1)*b1/beta1;
a1 = diff(v1)*b1/beta1;
j1 = diff(a1)*b1/beta1;

% Segment 2
A2 = [1, t2, t2^2, t2^3, t2^4, t2^5; % Start
      0, 1/beta2, 2*t2/beta2, 3*t2^2/beta2, 4*t2^3/beta2, 5*t2^4/beta2;
      0, 0, 2/beta2^2, 6*t2/beta2^2, 12*t2^2/beta2^2, 20*t2^3/beta2^2;
      1, t22, t22^2, t22^3, t22^4, t22^5; % End
      0, 1/beta2, 2*t22/beta2, 3*t22^2/beta2, 4*t22^3/beta2, 5*t22^4/beta2;
      0, 0, 2/beta2^2, 6*t22/beta2^2, 12*t22^2/beta2^2, 20*t22^3/beta2^2];
B2 = [5; % s_start, boundary conditions
      10; % v_start
      0;
      0; % s_end
      10;
      0];
C2 = inv(A2)*B2;

s2 = C2(1)+C2(2)*(th/b2)+C2(3)*(th/b2)^2+C2(4)*(th/b2)^3+C2(5)*(th/b1)^4+C2(6)*(th/b2)^5;
v2 = diff(s2)*(b2)/beta2;
a2 = diff(v2)*(b2)/beta2;
j2 = diff(a2)*(b2)/beta2;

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
%subplot(4,1,4);
%fplot(j1, [th1, th2]);
%hold on;
%fplot(j2, [th2, th3]);

%hold off;
%xlabel('Degrees');
%ylabel('Jerk');

