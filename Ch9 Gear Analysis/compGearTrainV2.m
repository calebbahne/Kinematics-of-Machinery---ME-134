%% ==============================================================
%  Two-Stage Compound Gear Train Design (Reverted or Non-Reverted)
%  --------------------------------------------------------------
%  PURPOSE:
%  Finds all integer gear tooth combinations (pinion1, gear1, pinion2, gear2)
%  that achieve a desired overall ratio within a specified tolerance.
% 
%  Useful when gear ratio > 10 to reduce tooth decay.
%
%  Calculates the minimum allowable number of pinion teeth 
%  based on pressure angle, module, and tooth profile
%  to avoid undercutting.
%
%  --------------------------------------------------------------
%  HOW TO USE:
%  1. Enter gear geometry and design parameters below.
%  2. Run the script.
%  3. The program lists all feasible gear sets, then reports:
%     - The combination with the lowest ratio error
%     - The combination with the least total number of teeth
%     - (Optional) Reverted combination satisfying N2+N3 = N4+N5
%
%  ==============================================================

clc; clear; close all;

%% ------------------ USER-DEFINED INPUTS -------------------------
% --- Gear geometry ---
module = 2.5;          % [mm] Metric module
phi = 20;            % [deg] Pressure angle
k = 1.0;             % [–] Profile factor (1 = full-depth, 0.8 = stub)

% --- Desired gear ratio ---
Ratio = 18;          % Desired overall gear ratio (> 1)

% --- Search and tolerance settings ---
Nmax = 100;          % Maximum number of teeth on any gear
eps   = 0.001;        % Initial allowable ratio error (1% tolerance)
maxIter = 10;        % Maximum times to double tolerance if no solution

% --- Reverted option ---
isReverted = true;   % true = also check reverted sets at the end

%% ------------------ GEOMETRIC MINIMUM TEETH CALCULATION ----------
stage_ratio_est = sqrt(Ratio);

% Minimum pinion teeth to avoid undercut (Shigley Eq. 9-9)
NP_min = ceil((2*k) / ((1 + 2*stage_ratio_est) * sind(phi)^2) * ...
              (stage_ratio_est + sqrt(stage_ratio_est^2 + ...
              (1 + 2*stage_ratio_est) * sind(phi)^2)));

Nmin = NP_min;

fprintf('------------------------------------------------------------\n');
fprintf(' Two-Stage Compound Gear Train Design\n');
fprintf('------------------------------------------------------------\n');
fprintf(' Module = %.2f mm | Pressure Angle = %.1f° | Profile Factor = %.1f\n', module, phi, k);
fprintf(' Desired Overall Ratio = %.3f\n', Ratio);
fprintf(' Minimum Pinion Teeth (undercut limit): %d\n', Nmin);
fprintf(' Search Range: %d ≤ teeth ≤ %d\n', Nmin, Nmax);
fprintf('------------------------------------------------------------\n');

%% ------------------ INITIALIZATION -----------------------------
solutions = [];       % Store [pinion1, gear1, pinion2, gear2, achievedRatio, error]
counter = 0;
iter = 0;
found = false;

%% ------------------ MAIN ALGORITHM LOOP ------------------------
while ~found && iter < maxIter
    iter = iter + 1;
    fprintf('\nIteration %d with tolerance ±%.4f\n', iter, eps);

    R_high = Ratio + eps;
    R_low  = Ratio - eps;
    R_high_stage = sqrt(R_high);
    R_low_stage  = sqrt(R_low);

    for pinion1 = Nmin:Nmax
        for gear1 = Nmin:Nmax
            stage1 = gear1 / pinion1;
            if stage1 < R_low_stage || stage1 > R_high_stage
                continue;
            end

            for pinion2 = Nmin:Nmax
                desired_stage2 = Ratio / stage1;
                gear2_est = desired_stage2 * pinion2;
                gear2 = round(gear2_est);

                if gear2 < Nmin || gear2 > Nmax
                    continue;
                end

                achievedRatio = (gear1/pinion1) * (gear2/pinion2);
                error = abs((achievedRatio - Ratio)/Ratio);

                if error <= eps
                    counter = counter + 1;
                    solutions(counter,:) = [pinion1, gear1, pinion2, gear2, achievedRatio, error];
                    found = true;
                end
            end
        end
    end

    if ~found
        eps = eps * 2;
    end
end

%% ------------------ RESULTS DISPLAY ----------------------------
if isempty(solutions)
    fprintf('\nNo feasible gear combinations found within %d tolerance doublings.\n', maxIter);
else
    num_solutions = size(solutions, 1);
    fprintf('\nFound %d feasible gear combinations:\n', num_solutions);
    
    % Determine how many rows to display
    rows_to_display = min(3, num_solutions);
    
    % Create a table with all variable names
    resultsTable = array2table(solutions(1:rows_to_display, :), ...
        'VariableNames', {'Pinion1','Gear1','Pinion2','Gear2','Achieved_Ratio','Relative_Error'});
    
    % Display the table (only the first few rows)
    disp(resultsTable);
    
    % Add ellipsis if there are more than 3 solutions
    if num_solutions > 3
        fprintf('[More rows available]\n');
    end
end

%% ------------------ BEST MATCH SUMMARIES -----------------------
if ~isempty(solutions)
    [~, idxErr] = min(solutions(:,6));
    bestError = solutions(idxErr,:);

    totalTeeth = sum(solutions(:,1:4), 2);
    [~, idxTeeth] = min(totalTeeth);
    bestCompact = solutions(idxTeeth,:);

    fprintf('--------------------------------------------------------\n');
    fprintf(' Most compact combination (fewest total teeth):\n');
    fprintf('  Pinion1 = %d, Gear1 = %d, Pinion2 = %d, Gear2 = %d\n', ...
        bestCompact(1), bestCompact(2), bestCompact(3), bestCompact(4));
    fprintf('  Achieved Ratio = %.4f (Error = %.4f%%, Total Teeth = %d)\n', ...
        bestCompact(5), bestCompact(6)*100, sum(bestCompact(1:4)));
    fprintf('--------------------------------------------------------\n');
end

%% ------------------ REVERTED TRAIN CHECK -----------------------
if isReverted && ~isempty(solutions)

    diffVals = abs((solutions(:,1) + solutions(:,2)) - (solutions(:,3) + solutions(:,4)));
    [minDiff, idxReverted] = min(diffVals);

    revertedSet = solutions(idxReverted,:);
    N2_rev = revertedSet(1); N3_rev = revertedSet(2);
    N4_rev = revertedSet(3); N5_rev = revertedSet(4);

    % --- NEW: Calculate Center Distance ---
    C_reverted = module / 2 * (N2_rev + N3_rev);

    fprintf('\nClosest reverted combination (N2 + N3 = N4 + N5):\n');
    fprintf('  Pinion1 = %d, Gear1 = %d, Pinion2 = %d, Gear2 = %d\n', ...
        N2_rev, N3_rev, N4_rev, N5_rev);
    fprintf('  Achieved Ratio = %.4f (Error = %.4f%%)\n', ...
        revertedSet(5), revertedSet(6)*100);
    %fprintf('  Sum check: N2+N3 = %d, N4+N5 = %d (Δ = %.3f)\n', ...
    %    N2_rev + N3_rev, N4_rev + N5_rev, minDiff);
    % --- NEW: Display Center Distance ---
    fprintf('  Required Center Distance (C) = %.3f mm\n', C_reverted);

    if minDiff < 1e-3
        fprintf('✅ Reverted geometry achieved.\n');
    else
        fprintf('⚙️ Closest reverted geometry (Δ = %.3f teeth).\n', minDiff);
    end
end