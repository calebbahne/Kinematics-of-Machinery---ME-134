% Lab 6 P2
a= 57.2;
b = 50.8;
c = 54.27;
d = 69.77;
th2 = 48.039;
th3 = 9.593;
th4 = 70;
dDot = -6.1;
w3 = dDot/((b*cosd(th3)+a*cosd(th2))/tand(th4)+b*sind(th3)+a*sind(th2))
cDot = (b*w3*cosd(th3)+a*w3*cosd(th2))/sind(th4)
vC = cDot*exp(1j*deg2rad(th4))
vD = 1j*w3*a*exp(1j*deg2rad(th2))+dDot