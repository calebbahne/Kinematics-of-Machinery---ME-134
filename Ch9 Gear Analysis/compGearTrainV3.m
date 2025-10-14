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
%  Now includes:
%   - Contact ratio calculations for both stages
%   - Recommended design selection based on strength/longevity
%
%  ==============================================================

clc; clear; close all;

%% ------------------ USER INPUTS -------------------------
module = 2.5;       % [mm] Metric module

phi = 20;           % [deg] Pressure angle
k = 1.0;            % [–] Profile factor (1 = full-depth, 0.8 = stub)
Ratio = 18;         % Desired overall gear ratio (> 1)
Nmax = 100;         % Max teeth

eps  = 0.001;       % Initial ratio tolerance
maxIter = 10;       % Max tolerance doublings
isReverted = true;  % true = check for reverted gear train sets

% --- Strength/Longevity Level ---
% 1 = Light, 2 = Standard, 3 = Heavy duty
strength_level = 2;

%% ------------------ STRENGTH SETTINGS -------------------
extra_teeth_table   = [1, 3, 6];      % Fixed teeth to add to Nmin
percent_extra_table = [0.05, 0.10, 0.20]; % Percent add-on to Nmin

%% ------------------ GEOMETRIC CALCS ---------------------
stage_ratio_est = sqrt(Ratio);
Nmin = ceil((2*k) / ((1 + 2*stage_ratio_est) * sind(phi)^2) * ...
          (stage_ratio_est + sqrt(stage_ratio_est^2 + ...
          (1 + 2*stage_ratio_est) * sind(phi)^2)));

fprintf('------------------------------------------------------------\n');
fprintf(' Two-Stage Compound Gear Train Design\n');
fprintf('------------------------------------------------------------\n');
fprintf(' Module = %.2f mm | Pressure Angle = %.1f° | Profile Factor = %.1f\n', module, phi, k);
fprintf(' Desired Overall Ratio = %.3f\n', Ratio);
fprintf(' Minimum Pinion Teeth (undercut limit): %d\n', Nmin);
fprintf('------------------------------------------------------------\n');

%% ------------------ MAIN SEARCH -------------------------
solutions = []; counter = 0; iter = 0; found = false;

while ~found && iter < maxIter
    iter = iter + 1;
    R_high = Ratio + eps; R_low = Ratio - eps;
    R_high_stage = sqrt(R_high); R_low_stage = sqrt(R_low);

    for N1 = Nmin:Nmax
        for N2 = Nmin:Nmax
            stage1 = N2 / N1;
            if stage1 < R_low_stage || stage1 > R_high_stage
                continue;
            end

            for N3 = Nmin:Nmax
                desired_stage2 = Ratio / stage1;
                N4 = round(desired_stage2 * N3);
                if N4 < Nmin || N4 > Nmax
                    continue;
                end

                achieved = (N2/N1) * (N4/N3);
                error = abs((achieved - Ratio)/Ratio);

                if error <= eps
                    % --- Contact Ratio Calculation for Each Stage ---
                    % Pitch, base, and addendum circles
                    rb1 = 0.5*module*N1*cosd(phi);
                    rb2 = 0.5*module*N2*cosd(phi);
                    ra1 = 0.5*module*(N1+2);
                    ra2 = 0.5*module*(N2+2);
                    C1 = 0.5*module*(N1+N2);
                    CR1 = (sqrt(ra2^2 - rb2^2) + sqrt(ra1^2 - rb1^2) - C1*sind(phi)) / (pi*module*cosd(phi));

                    rb3 = 0.5*module*N3*cosd(phi);
                    rb4 = 0.5*module*N4*cosd(phi);
                    ra3 = 0.5*module*(N3+2);
                    ra4 = 0.5*module*(N4+2);
                    C2 = 0.5*module*(N3+N4);
                    CR2 = (sqrt(ra4^2 - rb4^2) + sqrt(ra3^2 - rb3^2) - C2*sind(phi)) / (pi*module*cosd(phi));

                    CR_avg = (CR1 + CR2) / 2; % overall smoothness index

                    counter = counter + 1;
                    solutions(counter,:) = [N1, N2, N3, N4, achieved, error, C1, C2, CR1, CR2, CR_avg];
                    found = true;
                end
            end
        end
    end

    if ~found
        eps = eps * 2;
    end
end

%% ------------------ RESULTS DISPLAY ---------------------
if isempty(solutions)
    fprintf('\nNo feasible combinations found after %d tolerance doublings.\n', maxIter);
    return;
end

num_solutions = size(solutions,1);
fprintf('\nFound %d feasible gear sets.\n', num_solutions);

rows_to_display = min(5,num_solutions);
resultsTable = array2table(solutions(1:rows_to_display,:), ...
    'VariableNames', {'Pinion1','Gear1','Pinion2','Gear2','Achieved_Ratio','Rel_Error', ...
    'C1_mm','C2_mm','CR1','CR2','CR_Avg'});
disp(resultsTable);

%% ------------------ BEST & RECOMMENDED SELECTIONS ---------
[~, idxErr] = min(solutions(:,6)); bestError = solutions(idxErr,:);
[~, idxCompact] = min(sum(solutions(:,1:4),2)); bestCompact = solutions(idxCompact,:);

fprintf('------------------------------------------------------------\n');
fprintf(' Closest Ratio Match:\n');
fprintf('  Pinion1=%d, Gear1=%d, Pinion2=%d, Gear2=%d\n', bestError(1:4));
fprintf('  Ratio=%.4f (Error=%.4f%%)\n', bestError(5), bestError(6)*100);
fprintf('  CR_avg=%.3f\n', bestError(11));

fprintf('------------------------------------------------------------\n');
fprintf(' Most Compact Combination:\n');
fprintf('  Pinion1=%d, Gear1=%d, Pinion2=%d, Gear2=%d\n', bestCompact(1:4));
fprintf('  Ratio=%.4f (Error=%.4f%%)\n', bestCompact(5), bestCompact(6)*100);
fprintf('  CR_avg=%.3f\n', bestCompact(11));

%% ------------------ RECOMMENDED SELECTION -----------------
fixed_extra = extra_teeth_table(strength_level);
percent_extra = percent_extra_table(strength_level);
rec_min_teeth = max(Nmin + fixed_extra, ceil(Nmin * (1 + percent_extra)));
contact_target = 1.2;
tol_ratio = 0.01;

% Filter feasible sets that meet criteria
filtered = solutions(...
    solutions(:,1) >= rec_min_teeth & ...
    solutions(:,9) >= contact_target & ...
    solutions(:,10) >= contact_target & ...
    abs((solutions(:,5)-Ratio)/Ratio) <= tol_ratio, :);

fprintf('------------------------------------------------------------\n');
fprintf(' Recommended Selection Criteria:\n');
fprintf('  - Pinion1, Pinion2 ≥ %d (strength margin)\n', rec_min_teeth);
fprintf('  - Contact Ratio ≥ %.2f per mesh\n', contact_target);
fprintf('  - Ratio within ±%.2f%% of target\n', tol_ratio*100);
fprintf('------------------------------------------------------------\n');

if isempty(filtered)
    fprintf(' No combination meets all criteria. Consider higher module or new ratio split.\n');
else
    [~, idxBestCR] = max(filtered(:,11));
    [~, idxCompact2] = min(sum(filtered(:,1:4),2));
    bestHighCR = filtered(idxBestCR,:);
    bestSmall = filtered(idxCompact2,:);

    fprintf(' Recommended (Highest Contact Ratio):\n');
    fprintf('  Pinion1=%d, Gear1=%d, Pinion2=%d, Gear2=%d\n', bestHighCR(1:4));
    fprintf('  Ratio=%.3f | CR_Avg=%.3f | Total Teeth=%d\n', ...
        bestHighCR(5), bestHighCR(11), sum(bestHighCR(1:4)));

    fprintf('------------------------------------------------------------\n');
    fprintf(' Recommended (Most Compact Feasible):\n');
    fprintf('  Pinion1=%d, Gear1=%d, Pinion2=%d, Gear2=%d\n', bestSmall(1:4));
    fprintf('  Ratio=%.3f | CR_Avg=%.3f | Total Teeth=%d\n', ...
        bestSmall(5), bestSmall(11), sum(bestSmall(1:4)));
end

%% ------------------ REVERTED TRAIN CHECK -----------------
if isReverted && ~isempty(solutions)
    diffVals = abs((solutions(:,1)+solutions(:,2)) - (solutions(:,3)+solutions(:,4)));
    [minDiff, idxRev] = min(diffVals);
    rev = solutions(idxRev,:);
    C_rev = module/2*(rev(1)+rev(2));

    fprintf('\n------------------------------------------------------------\n');
    fprintf(' Closest Reverted Combination (N2+N3 ≈ N4+N5):\n');
    fprintf('  Pinion1=%d, Gear1=%d, Pinion2=%d, Gear2=%d\n', rev(1:4));
    fprintf('  Ratio=%.4f (Error=%.4f%%)\n', rev(5), rev(6)*100);
    fprintf('  Center Distance (C) = %.2f mm\n', C_rev);
    if minDiff < 1e-3
        fprintf(' ✅ Reverted geometry achieved.\n');
    else
        fprintf(' ⚙️ Closest reverted geometry (Δ=%.3f teeth)\n', minDiff);
    end
end
