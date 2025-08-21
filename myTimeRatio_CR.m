function [delta] = myTimeRatio_CR(TR)
% Crank-Rocker Time Ratio -> angle calculator
% Returns delta, the angle between the two extension lines
% TR is the time ratio, alpha/beta

alpha = (TR*360)./(1+TR);
delta = abs(180 - alpha);
end