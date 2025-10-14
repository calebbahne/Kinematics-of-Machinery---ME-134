%% ==============================================================
%  Two-Gear Pair Design Finder
%  --------------------------------------------------------------
%  PURPOSE:
%  Finds all integer tooth combinations (pinion, gear) that achieve
%  a desired gear ratio within a given tolerance.
%
%  Calculates the minimum allowable number of pinion teeth to
%  avoid undercut based on module, pressure angle, and profile factor.
%
%  Reports:
%   - Feasible combinations
%   - Center to center distance (C2C) and pitch diameters (Dp)
%   - Closest ratio match and most compact pair
%
%  --------------------------------------------------------------
%  HOW TO USE:
%   1. Enter design parameters below.
%   2. Run the script.
%   3. Review table of feasible solutions and best matches.
%
%  ==============================================================

clc; clear; close all;

%% ---------------- USER INPUTS ----------------
Ratio = 4.25;            % Desired gear ratio (>1 means reduction; keep Ratio < 10)

module = 2.5;         % [mm] Metric module
phi = 20;             % [deg] Pressure angle
k = 1;                % [–] Profile factor (1 = full-depth, 0.8 = stub)
Nmax = 200;           % Max teeth

eps = 0.01;           % Initial allowable ratio error (0.001 = ±0.1%)
maxIter = 10;         % Max tolerance doublings
rows_to_display = 8;  % Number of gear pairs to display

%% -------------- MINIMUM PINION TEETH ----------------
% Shigley Eq. (9-9) approximation for avoiding undercut
Nmin = ceil((2*k)/((1 + 2*Ratio)*sind(phi)^2) * ...
             (Ratio + sqrt(Ratio^2 + (1 + 2*Ratio)*sind(phi)^2)));

fprintf('------------------------------------------------------------\n');
fprintf(' Two-Gear Pair Design\n');
fprintf('------------------------------------------------------------\n');
fprintf(' Module = %.2f mm | Pressure Angle = %.1f° | Profile Factor = %.1f\n', module, phi, k);
fprintf(' Desired Ratio = %.3f\n', Ratio);
fprintf(' Minimum Pinion Teeth (undercut limit): %d\n', Nmin);
fprintf(' Search Range: %d ≤ teeth ≤ %d\n', Nmin, Nmax);
fprintf('------------------------------------------------------------\n');

%% -------------- MAIN SEARCH LOOP ----------------
solutions = []; counter = 0; iter = 0; found = false;

while ~found && iter < maxIter
    iter = iter + 1;
    fprintf('\nIteration %d with tolerance ±%.4f\n', iter, eps);

    R_high = Ratio + eps;
    R_low  = Ratio - eps;

    for pinion = Nmin:Nmax
        for gear = Nmin:Nmax
            achievedRatio = gear / pinion;

            if achievedRatio < R_low || achievedRatio > R_high
                continue;
            end

            % --- Geometry ---
            dp_pinion = module * pinion;   % Pitch diameter of pinion [mm]
            dp_gear   = module * gear;     % Pitch diameter of gear [mm]
            C         = 0.5 * module * (pinion + gear); % Center distance [mm]

            error = abs((achievedRatio - Ratio)/Ratio);

            counter = counter + 1;
            solutions(counter,:) = [pinion, gear, achievedRatio, error, dp_pinion, dp_gear, C];
            found = true;
        end
    end

    if ~found
        eps = eps * 2;
    end
end

%% -------------- RESULTS DISPLAY ----------------
if isempty(solutions)
    fprintf('\nNo feasible gear pairs found within %d tolerance doublings.\n', maxIter);
else
    num_solutions = size(solutions,1);
    fprintf('\nFound %d feasible gear pairs:\n', num_solutions);

    rows_to_display = min(rows_to_display,num_solutions);

    resultsTable = array2table(solutions(1:rows_to_display,:), ...
        'VariableNames', {'Pinion','Gear','Achieved_Ratio','Rel_Error','Dp_Pinion_mm','Dp_Gear_mm','C2C_mm'});

    disp(resultsTable);
    if num_solutions > rows_to_display
        fprintf('[%g more rows available]\n',num_solutions-rows_to_display);
    end
end

%% -------------- BEST MATCHES ----------------
if Ratio >= 10
    warning('\nDesired ratio (%.2f) is high — consider using the compound gear train code for better design efficiency.', Ratio);
end

if ~isempty(solutions)
    % Best ratio match
    [~, idxErr] = min(solutions(:,4));
    bestError = solutions(idxErr,:);

    % Most compact (fewest total teeth)
    totalTeeth = sum(solutions(:,1:2),2);
    [~, idxCompact] = min(totalTeeth);
    bestCompact = solutions(idxCompact,:);

    fprintf('------------------------------------------------------------\n');
    fprintf(' Closest Ratio Match:\n');
    fprintf('  Pinion = %d, Gear = %d\n', bestError(1), bestError(2));
    fprintf('  Achieved Ratio = %.4f (Error = %.4f%%)\n', bestError(3), bestError(4)*100);
    fprintf('  Center Distance = %.3f mm\n', bestError(7));
    fprintf('------------------------------------------------------------\n');
    fprintf(' Most Compact Combination:\n');
    fprintf('  Pinion = %d, Gear = %d\n', bestCompact(1), bestCompact(2));
    fprintf('  Achieved Ratio = %.4f (Error = %.4f%%)\n', bestCompact(3), bestCompact(4)*100);
    fprintf('  Center Distance = %.3f mm\n', bestCompact(7));
    fprintf('------------------------------------------------------------\n');
end
