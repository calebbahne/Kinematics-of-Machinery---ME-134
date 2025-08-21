function [grashofTF, GrashofCase] = isGrashof(a,b,c,d)
% Returns the grashof condition (yes or no) and case for a set of link
% link lengths a-d
minVal = min([a,b,c,d]);
maxVal = max([a,b,c,d]);
SL = minVal+maxVal;
PQ = a+b+c+d-SL;

if (SL < PQ)
    grashofTF = true;
    GrashofCase = 1;
    return;
elseif (SL > PQ)
    grashofTF = false;
    GrashofCase = 2;
    return;
elseif (SL == PQ)
    grashofTF = true;
    GrashofCase = 3;
    return;
end
end