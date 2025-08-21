syms th;
b1 = 90;
b2 = 90;
h = 1;
w = 1; % rad/s
beta1 = b1/rad2deg(w); % time to reach b1 (double check)
beta2 = b2/rad2deg(w);

% Calculate coefficients C3 thru C5 for rise
A1 = [1 1 1 1; 4 5 6 7; 12 20 30 42; 24 60 120 210];
B1 = [h; 0; 0; 0];
C1 = inv(A1)*B1

s1 = C1(1)*(th./b1).^4+C1(2)*(th./b1).^5+C1(3)*(th./b1).^6+C1(4)*(th./b1).^7;

% Calculate coefficients C3 thru C5 for fall
A2 = [1 1 1 1; 4 5 6 7; 12 20 30 42; 24 60 120 210];
B2 = [-h; 0; 0; 0];
C2 = inv(A2)*B2

s2 = C2(1)*(th./b2).^4+C2(2)*(th./b2).^5+C2(3)*(th./b2).^6+C2(4)*(th./b2).^7;

% Calculate dderivatives
v1 = diff(s1)*b1/beta1;
a1 = diff(v1)*b1/beta1;
j1 = diff(a1)*b1/beta1;

v2 = diff(s2)*b2/beta2;
a2 = diff(v2)*b2/beta2;
j2 = diff(a2)*b2/beta2;

% Plot the results
% Position
subplot(4,1,1);
fplot(s1, [0,b1]); % Must be consistent with where you define 0
xlabel("Degrees");
ylabel("Displacement");
grid on;

%{
% Plot the results
% Position
subplot(4,1,1);
fplot(0, [0,90]); % Must be consistent with where you define 0
hold on;
fplot(s1, [90,b1+90]);
hold on;
fplot(h, [180,270]);
hold on;
fplot(s2, [0,90]);
xlabel("Degrees");
ylabel("Displacement");
grid on;

% Velocity
subplot(4,1,2);
fplot(0, [0,90]); % Must be consistent with where you define 0. Range
hold on;
fplot(v1, [90,b1+90]);
hold on;
fplot(0, [180,270]);
hold on;
fplot(v2, [0,90]);
xlabel("Degrees");
ylabel("Velocity");
grid on;

% Acceleration
subplot(4,1,3);
fplot(0, [0,90]); % Must be consistent with where you define 0
hold on;
fplot(a1, [90,b1+90]);
hold on;
fplot(0, [180,270]);
hold on;
fplot(a2, [0,90]);
xlabel("Degrees");
ylabel("Acceleration");
grid on;

% Jerk
subplot(4,1,4);
fplot(0, [0,90]); % Must be consistent with where you define 0
hold on;
fplot(j1, [90,b1+90]);
hold on;
fplot(0, [180,270]);
hold on;
fplot(j2, [0,90]);
xlabel("Degrees");
ylabel("Jerk");
grid on;
%}





