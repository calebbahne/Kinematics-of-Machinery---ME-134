%% P4-18f crank-slider th3 calculator
% Caleb Bahne

%%
% *Angle calculator for th3 and d of crank slider (degrees)*

% a,b,d = side lengths (a = L2, b = L3,... CW from driving)
% c is the offset (negative is down)
% th4 is fixed, unchanging

% th3 over the top (vector B -> A)
% d can change based on left right (negative if left of O2)
clc; clear;

%%
% *User Inputs*
a = 62; % L2     
b = 130;
c = 52;      % offset above(+)/below (-) O2
delta = -90;  % angle between LCS and GCS
th2 = delta:1:(delta+360);

%% 
% *Calculate Theta3 (over the top*)
th3_1 = asind((a.*sind(th2)-c)./b); % crossed (d = pos, slider on right of O2)
th3_2 = asind(-(a.*sind(th2)-c)./b) + 180; % open (d = neg, slider on left)

% Calculate d
d_1 = a.*cosd(th2)-b.*cosd(th3_1); % crossed (left of O2)
d_2 = a.*cosd(th2)-b.*cosd(th3_2); % open (right of O2)

%%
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
