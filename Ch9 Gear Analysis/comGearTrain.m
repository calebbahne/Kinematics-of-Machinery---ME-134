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
%
%  NOTES:
%  - “Reverted” geometry (equal shaft spacing) must be verified separately.
%  - This version focuses on ratio matching and manufacturable limits.
%  ==============================================================

clc; clear; close all;

%% ------------------ USER-DEFINED INPUTS -------------------------
% --- Gear geometry ---
module = 2;          % [mm] Metric module
phi = 20;            % [deg] Pressure angle
k = 1.0;             % Profile factor (1 = full-depth, 0.8 = stub)

% --- Desired gear ratio ---
Ratio = 25;          % Desired overall gear ratio (> 1)

% --- Search and tolerance settings ---
Nmax = 120;          % Maximum number of teeth on any gear
eps   = 0.01;        % Initial allowable ratio error (1% tolerance)
maxIter = 10;        % Maximum times to double tolerance if no solution

%% ------------------ GEOMETRIC MINIMUM TEETH CALCULATION ----------
% For a two-stage compound train, assume each stage ≈ sqrt(total ratio)
stage_ratio_est = sqrt(Ratio);

% Minimum pinion teeth to avoid undercut (Shigley, Eq. 9-9)
NP_min = ceil((2*k) / ((1 + 2*stage_ratio_est) * sind(phi)^2) * ...
              (stage_ratio_est + sqrt(stage_ratio_est^2 + ...
              (1 + 2*stage_ratio_est) * sind(phi)^2)));

% Use this as minimum in search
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
counter = 0;          % Count of found solutions
iter = 0;             % Tolerance-doubling iteration counter
found = false;        % Flag for at least one solution

%% ------------------ MAIN ALGORITHM LOOP ------------------------
while ~found && iter < maxIter
    iter = iter + 1;
    fprintf('\nIteration %d with tolerance ±%.4f\n', iter, eps);

    % Compute high/low bounds for ratio search
    R_high = Ratio + eps;
    R_low  = Ratio - eps;

    % Limit the first stage ratio to around the square root of total ratio
    R_high_stage = sqrt(R_high);
    R_low_stage  = sqrt(R_low);

    % Loop through all possible tooth counts
    for pinion1 = Nmin:Nmax
        for gear1 = Nmin:Nmax
            stage1 = gear1 / pinion1;

            % Skip if stage1 ratio is outside logical bounds
            if stage1 < R_low_stage || stage1 > R_high_stage
                continue;
            end

            for pinion2 = Nmin:Nmax
                % Compute required gear2 to achieve total ratio
                desired_stage2 = Ratio / stage1;
                gear2_est = desired_stage2 * pinion2;
                gear2 = round(gear2_est);

                % Skip invalid tooth counts
                if gear2 < Nmin || gear2 > Nmax
                    continue;
                end

                % Compute achieved ratio and relative error
                achievedRatio = (gear1/pinion1) * (gear2/pinion2);
                error = abs((achievedRatio - Ratio)/Ratio);

                % Accept if within tolerance
                if error <= eps
                    counter = counter + 1;
                    solutions(counter,:) = [pinion1, gear1, pinion2, gear2, achievedRatio, error];
                    found = true;
                end
            end
        end
    end

    % If none found, double tolerance and retry
    if ~found
        eps = eps * 2;
    end
end

%% ------------------ RESULTS DISPLAY ----------------------------
if isempty(solutions)
    fprintf('\nNo feasible gear combinations found within %d tolerance doublings.\n', maxIter);
else
    fprintf('\nFound %d feasible gear combinations:\n', size(solutions,1));
    resultsTable = array2table(solutions, ...
        'VariableNames', {'Pinion1','Gear1','Pinion2','Gear2','Achieved_Ratio','Relative_Error'});
    disp(resultsTable);
end

%% ------------------ BEST MATCH SUMMARIES -----------------------
if ~isempty(solutions)
    % 1. Combination with lowest ratio error
    [~, idxErr] = min(solutions(:,6));
    bestError = solutions(idxErr,:);

    % 2. Combination with fewest total teeth (compactness)
    totalTeeth = sum(solutions(:,1:4), 2);
    [~, idxTeeth] = min(totalTeeth);
    bestCompact = solutions(idxTeeth,:);

    fprintf('--------------------------------------------------------\n');
    fprintf(' Best match (lowest ratio error):\n');
    fprintf('  Pinion1 = %d, Gear1 = %d, Pinion2 = %d, Gear2 = %d\n', ...
        bestError(1), bestError(2), bestError(3), bestError(4));
    fprintf('  Achieved Ratio = %.4f (Error = %.4f%%)\n', ...
        bestError(5), bestError(6)*100);

    fprintf('--------------------------------------------------------\n');
    fprintf(' Most compact combination (fewest total teeth):\n');
    fprintf('  Pinion1 = %d, Gear1 = %d, Pinion2 = %d, Gear2 = %d\n', ...
        bestCompact(1), bestCompact(2), bestCompact(3), bestCompact(4));
    fprintf('  Achieved Ratio = %.4f (Error = %.4f%%, Total Teeth = %d)\n', ...
        bestCompact(5), bestCompact(6)*100, sum(bestCompact(1:4)));
    fprintf('--------------------------------------------------------\n');
end
