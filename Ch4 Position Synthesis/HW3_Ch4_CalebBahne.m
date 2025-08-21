% Homework 3 Chapter 4
% Caleb Bahne

%%
% *Problem 4-18b*
% Calculates th4, th3, mu for a general fourbar mechanism.
% Prints theta wrt global

% User Inputs: side lengths, theta 2
clc; clear;

% *Get user input*
a = 40; % L2
b = 96; % L3
c = 122; % L4
d = 162; % L1
th2 = 0:1:360; %1-2
delta = -25; % Angle between GCS and LCS
% open or closed adjusted later

% *Solve for th3, th4*

% Calculate K values
K1 = d./a;
K2 = d./c;
K3 = (a.^2-b.^2+c.^2+d.^2)./(2.*a.*c);
K4 = d./b;
K5 = (c.^2-a.^2-b.^2-d.^2)./(2.*a.*b);

% Calculate A-F
A = cosd(th2)-K1-K2.*cosd(th2)+K3; % use cosd and sind every time*
B = -2*sind(th2);
C = K1-(K2+1).*cosd(th2)+K3;
D = cosd(th2)-K1+K4.*cosd(th2)+K5; % Don't actually need dots here
E = -2.*sind(th2);
F = K1+(K4-1).*cosd(th2)+K5;

% Calculate theta values
th4_1 = 2*atand(((-B+sqrt(B.^2-4*A.*C))./(2*A))); % Crossed+: coupler (L3) above X
th4_2 = 2*atand(((-B-sqrt(B.^2-4*A.*C))./(2*A))); % Open-: coupler below x axis
% th4 at joint between links 1 and 4

th3_1 = 2*atand((-E+sqrt(E.^2-4*D.*F))./(2.*D)); % Crossed+
th3_2 = 2*atand((-E-sqrt(E.^2-4*D.*F))./(2.*D)); % Open-
% th3 at joint between links 2 and 3

% Calculate the transmission angle
th_trans1 = abs(th3_1-th4_1); % Crossed
th_trans2 = abs(th3_2-th4_2); % Open

mu1 = th_trans1;
mu2 = th_trans2;

% If mu >= 90, make mu less than 90
mu1(th_trans1 >= 90) = 180 - th_trans1(th_trans1 >= 90);
mu2(th_trans2 >= 90) = 180 - th_trans2(th_trans2 >= 90);

% Plot the results
plot(th2+delta, th3_2+delta); % open
hold on;
plot(th2+delta, th4_2+delta);
plot(th2+delta,mu2+delta);
title('Angles wrt th2 (GCS)');
xlabel('Angle of th2 (deg)');
ylabel('Angle (deg)');
legend('th3', 'th4', 'mu');
grid on;
hold off;

%% 
% *Problem 4-18f*
% Crank-slider th3 calculator
% *Angle calculator for th3 and d of crank slider (degrees)*

% a,b,d = side lengths (a = L2, b = L3,... CW from driving)
% c is the offset (negative is down)
% th4 is fixed, unchanging

% th3 over the top (vector B -> A)
% d can change based on left right (negative if left of O2)
clc; clear;

% *User Inputs*
a = 62; % L2     
b = 130;
c = 52;      % offset above(+)/below (-) O2
delta = -90;  % angle between LCS and GCS
th2 = delta:1:(delta+360);

% *Calculate Theta3 (over the top*)
th3_1 = asind((a.*sind(th2)-c)./b); % crossed (d = pos, slider on right of O2)
th3_2 = asind(-(a.*sind(th2)-c)./b) + 180; % open (d = neg, slider on left)

% Calculate d
d_1 = a.*cosd(th2)-b.*cosd(th3_1); % crossed (left of O2)
d_2 = a.*cosd(th2)-b.*cosd(th3_2); % open (right of O2)

% Plot th3
figure(1);
plot(th2-delta, th3_2-th3_2(1)); % open
title('Angular displacement: change of th3 (GCS)');
xlabel('Angle of th2 (deg)');
ylabel('Angle of th3 (deg)');
grid on;
hold off;

% Plot displacement d
figure(2);
plot(th2-delta, d_2); % open
title('Displacement of slider (GCS)');
xlabel('Angle of th2 (deg)');
ylabel('Displacement of slider (mm)');
grid on;
hold off;

%% 
% *Problem 4-23*
% Calculates th4 and th3 for a general fourbar mechanism.

% User Inputs: side lengths, theta 2
clc; clear;

% *Get user input*
a = 1; % L2
b = 2.06; % L3
c = 2.33; % L4
d = 2.22; % L1
th2 = 0:1:360; %1-2
thPA = -31; % angle between P and A
PA = 3.06; % length between P and A
delta = 0; % Angle between GCS and LCS
% open or closed adjusted later

% *Solve for th3, th4*

% Calculate K values
K1 = d./a;
K2 = d./c;
K3 = (a.^2-b.^2+c.^2+d.^2)./(2.*a.*c);
K4 = d./b;
K5 = (c.^2-a.^2-b.^2-d.^2)./(2.*a.*b);

% Calculate A-F
A = cosd(th2)-K1-K2.*cosd(th2)+K3; % use cosd and sind every time*
B = -2*sind(th2);
C = K1-(K2+1).*cosd(th2)+K3;
D = cosd(th2)-K1+K4.*cosd(th2)+K5; % Don't actually need dots here
E = -2.*sind(th2);
F = K1+(K4-1).*cosd(th2)+K5;

% Calculate theta values
th4_1 = 2*atand(((-B+sqrt(B.^2-4*A.*C))./(2*A))); % Crossed+: coupler (L3) above X
th4_2 = 2*atand(((-B-sqrt(B.^2-4*A.*C))./(2*A))); % Open-: coupler below x axis
% th4 at joint between links 1 and 4

th3_1 = 2*atand((-E+sqrt(E.^2-4*D.*F))./(2.*D)); % Crossed+
th3_2 = 2*atand((-E-sqrt(E.^2-4*D.*F))./(2.*D)); % Open-
% th3 at joint between links 2 and 3

% Calculate the transmission angle
th_trans1 = abs(th3_1-th4_1); % Crossed
th_trans2 = abs(th3_2-th4_2); % Open

if th_trans1 < 90 % Crossed
    mu1 = th_trans1; 
else
    mu1 = 180-th_trans1;
end

if th_trans2 < 90 % Open
    mu2 = th_trans2;
else
    mu2 = 180-th_trans2;
end

% Plot th3
figure(3);
plot(th2+delta, th3_2+delta);
hold on;
plot(th2+delta, th4_2+delta)
title('Angular Displacement (GCS)');
xlabel('Angle of th2 (deg)');
ylabel('Angle (deg)');
legend('th3', 'th4');
grid on;
hold off;

% Set up the Euler form
% Must convert to radians first. **
Rp = a.*exp(1j.*deg2rad(th2)) + PA.*exp(1j.*deg2rad(th3_2+thPA)); % use open condition here

% Separate real and imaginary form
Rpx = real(Rp);
Rpy = imag(Rp);

% Find the absolute positions with the delta form
RX = Rpx.*cosd(delta)-Rpy.*sind(delta);
RY = Rpx.*sind(delta)+Rpy.*cosd(delta);

% Plot the results
figure(4);
plot(RX, RY);
title('Path of Point P (GCS)');
xlabel('X Position (in)');
ylabel('Y Position (in)');
grid on;

%% 
% *Problem 4-29*
% Calculates th4, th3, mu for a general fourbar mechanism.
% Prints theta wrt global

% User Inputs: side lengths, theta 2
clc; clear;

% Get user input
a = 0.75; % L2
b = 0.68; % L3
c = 0.85; % L4
d = 1.82; % L1
%th2 = 0:1:360; %1-2 % Will be calculated with toggle positions
delta = 0; % Angle between GCS and LCS
thPA = 54; % angle between P and A
PA = 0.97; % length between P and A
% open or closed adjusted later

% Calculate the toggle positions

%th2_togInv = acosd((a^2+d^2-b^2-c^2)/(2*a*d)+(b*c)/(a*d)) 
% Invalid bc acosd(>1) -> imaginary

th2_tog2 = acosd((a^2+d^2-b^2-c^2)/(2*a*d)-(b*c)/(a*d));
th2_tog1 = -th2_tog2;

% th2 can vary between th2_tog1 and 2, which are symmetric about the x axis
th2 = th2_tog1:1:th2_tog2;

% *Solve for th3, th4*

% Calculate K values
K1 = d./a;
K2 = d./c;
K3 = (a.^2-b.^2+c.^2+d.^2)./(2.*a.*c);
K4 = d./b;
K5 = (c.^2-a.^2-b.^2-d.^2)./(2.*a.*b);

% Calculate A-F
A = cosd(th2)-K1-K2.*cosd(th2)+K3; % use cosd and sind every time*
B = -2*sind(th2);
C = K1-(K2+1).*cosd(th2)+K3;
D = cosd(th2)-K1+K4.*cosd(th2)+K5; % Don't actually need dots here
E = -2.*sind(th2);
F = K1+(K4-1).*cosd(th2)+K5;

% Calculate theta values
th4_1 = 2*atand(((-B+sqrt(B.^2-4*A.*C))./(2*A))); % Crossed+: coupler (L3) above X
th4_2 = 2*atand(((-B-sqrt(B.^2-4*A.*C))./(2*A))); % Open-: coupler below x axis
% th4 at joint between links 1 and 4

th3_1 = 2*atand((-E+sqrt(E.^2-4*D.*F))./(2.*D)); % Crossed+
th3_2 = 2*atand((-E-sqrt(E.^2-4*D.*F))./(2.*D)); % Open-
% th3 at joint between links 2 and 3

% The four bar is in its open configuration
% The coupler is above the line between A and B

% Plot the angular displacement
figure(5)
plot(th2+delta, th3_2+delta); % open
hold on;
plot(th2+delta, th4_2+delta);
title('Angles wrt th2 (GCS)');
xlabel('Angle of th2 (deg)');
ylabel('Angle (deg)');
legend('th3', 'th4', Location='northwest')
grid on;
hold off;

% Set up the Euler form for path of P
% Must convert to radians first. ***
Rp = a.*exp(1j.*deg2rad(th2)) + PA.*exp(1j.*deg2rad(th3_2+thPA)); % use open condition here

% Separate real and imaginary form
Rpx = real(Rp);
Rpy = imag(Rp);

% Find the absolute positions with the delta form
RX = Rpx.*cosd(delta)-Rpy.*sind(delta);
RY = Rpx.*sind(delta)+Rpy.*cosd(delta);

% Plot the results
figure(6)
plot(RX, RY);
title('Path of Point P (GCS)');
xlabel('X Position (in)');
ylabel('Y Position (in)');
grid on;