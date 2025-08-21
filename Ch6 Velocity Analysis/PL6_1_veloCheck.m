% Lab 6 P1

a = 38.1;
d = 50.8;
b = 77.25;
c = 114;
th2 = 150;
th3 = 115.286;
w2 = 15.708;

w3 = (-a*w2*cosd(th2)-a*w2*sind(th2)*tand(th3))/(-b*sind(th3)*tand(th3)-b*cosd(th3))
bDot = (-a*w2*sind(th2)+b*w3*sind(th3))/cosd(th3)

w4 = w3;

vB = 1j*w2*25.4*exp(1j*deg2rad(th2))
vC = 1j*w4*c*exp(1j*deg2rad(th3))