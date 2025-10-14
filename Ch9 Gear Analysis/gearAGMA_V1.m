clear
clc

Qv = 6; % quality #
HB = 250; % Brinell hardness #
phi = 20; % pressure angle in degrees 
np = 1750; % angular speed of pinion in rpm
ng = 465; % angular speed of gear in rpm
Np = 24; % # of teeth for pinion [FIX LATER]
Ng = 88; % # of teeth for gear [FIX LATER]
dp = 0.75; % pitch diameter of pinion in inches [FIX LATER]
dg =2.75; % pitch diameter of gear in inches [FIX LATER]
mG = dg/dp; % gear ratio [FIX LATER]
P = Np/dp % diametrical pitch in teeth/in 
F = 0.1875; % face width in inches [FIX LATER]
V = pi*np*dp/12; % velocity of gear set in ft/min
H = 2; % Power in hp
Wt = H*33000/V % Transmitted load in lbs 
NCp = 4*52*5*8*60*np; % # of cycles for pinion 
NCg = 4*52*5*8*60*ng; % # of cycles for gear 

Ko = 1; % overload factor 
B = 0.25*(12-Qv)^(2/3); 
A = 50+56*(1-B); 
Kv = ((A + sqrt(V))/A)^B % dynamic factor
Ks = 1; % size factor
Km = 1.6; % load distribution factor 
Kb = 1; % rim thickess factor
Cp = 2300; % elastic coefficient 
I = cosd(phi)*sind(phi)/2 * mG/(mG+1); % surface-strength geometry factor
St = 77.3*HB + 12800; % gear bending strength in psi
YNp = 1.3558*(NCp)^-0.0178; % bending strength stress-cycle factor for pinion
YNg = 1.3558*(NCg)^-0.0178; % bending strength stress-cycle factor for gear
Jp = 0.36; % bending-strength geometry factor for pinion [FIX LATER]
Jg = 0.43; % bending-strength geometry factor for gear [FIX LATER]
KT = 1; % temperature factor 
KR = 1; % reliability factor
Cf = 1; % surface condition factor 
Sc = 322*HB +29100; % gear contact strength in psi
ZNp = 1.4488*(NCp)^-0.023; % contact strength stress-cycle factor for pinion
ZNg = 1.4488*(NCg)^-0.023; % contact strength stress-cycle factor for pinion
CH = 1; % hardness-ratio factor 

Sbp = (Wt*Ko*Kv*Ks)*(P/F)*(Km*Kb)/Jp % bending stress of pinion 
Sbg = Wt*Ko*Kv*Ks*P*Km*Kb/(F*Jg) % bending stress of gear 
SFp = St*YNp/(Sbp*KT*KR) % bending factor of safety of pinion
SFg = St*YNg/(Sbg*KT*KR) % bending factor of safety of gear

Scp = Cp*sqrt(Wt*Ko*Kv*Ks*Km*Cf/(dp*F*I)) % contact stress of pinion 
Scg = Cp*sqrt(Wt*Ko*Kv*Ks*Km*Cf/(dg*F*I)) % contact stress of gear 
SHp = Sc*ZNp*CH/(Scp*KT*KR) % contact factor of safety of pinion
SHg = Sc*ZNg*CH/(Scg*KT*KR) % contact factor of safety of gear