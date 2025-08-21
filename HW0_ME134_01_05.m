[t,y]=MyRK4(f,a,b,n,alp)% Homework 0
% Caleb Bahne
%%
% *Problem 1*
x = 1 + 1;
disp(x)
%%
% *Problem 2*
x = 2 + 2;
disp(x)
%%
% *Problem 3*
x = 3 + 3;
disp(x)
%%
% *Problem 4*
% This problem deals with loops, which are inefficient for Matlab
for n = 1:4
    x(n) = sin((n-1)*pi/4); 
end
% This is better: 
n = 0:3;
x = sin(n*pi/4);
fprintf('x = %8.6f\n',x);

% Format a vector
x = 0:2;
fprintf('%1d\n',x);

% Format a table
x = 1:3;
y = x.^2;
fprintf('%1d %1d\n',[x; y]); 
%%
% *Problem 5*
% Stem Plot
n = 0:16;
x = sqrt(2) *sin (n*pi/4);
figure (1)
stem (n,x, 'ob')
axis ([0 16 -2 2]) 
grid on
set (gca, 'FontSize', 12) 
set (gca, 'XTick', 0:4:16) 
set (gca, 'YTick', -2:2) 
title('Sinusoid')
xlabel('Time Index')
ylabel('Signal')
set (findobj (gcf, 'LineWidth', 0.5), 'LineWidth',2) 
saveas (1, 'Sinusoid', 'jpg')
