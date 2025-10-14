%% ==============================================================
%  Two-Gear Pair Design Finder (with Contact Ratio + Tooth-Addition Recommendation)
%  --------------------------------------------------------------
%  PURPOSE:
%  Finds integer tooth combinations (pinion, gear) that achieve
%  a desired gear ratio within a given tolerance.
%  Adds transverse contact ratio calculation for each feasible pair
%  and prints a recommendation for adding extra teeth to the minimum
%  pinion teeth to improve strength/longevity.
%  --------------------------------------------------------------

clc; clear; close all;

%% ---------------- USER INPUTS ----------------
Ratio = 3;            % Desired gear ratio (>1 means reduction; keep Ratio < 10)

module = 2.5;         % [mm] Metric module
phi = 20;             % [deg] Pressure angle
k = 1;                % [–] Profile factor (1 = full-depth, 0.8 = stub)
Nmax = 200;           % Max teeth

eps = 0.001;           % Initial allowable ratio error (0.001 = ±0.1%)
maxIter = 10;         % Max tolerance doublings
rows_to_display = 8;  % Number of gear pairs to display

% --- standard tooth dimensions (can be changed if desired) ---
addendum = 1 * module;     % standard full-depth addendum
dedendum = 1.25 * module;  % standard full-depth dedendum

% --- Strength recommendation parameters (Beta) ---
% strength_level: 1..5 (1 = minimum, 5 = very robust). This maps to a recommended
% fixed number of extra teeth and a percent increase to the theoretical minimum.
strength_level = 3;  % set 1..5 as desired
extra_teeth_table = [2, 3, 4, 6, 8];        % fixed extra teeth for levels 1..5
percent_extra_table = [0.02, 0.03, 0.05, 0.08, 0.12]; % percent increase for levels 1..5

%% -------------- MINIMUM PINION TEETH ----------------
% Shigley Eq. (9-9) approximation for avoiding undercut
Nmin = ceil((2*k)/((1 + 2*Ratio)*sind(phi)^2) * ...
             (Ratio + sqrt(Ratio^2 + (1 + 2*Ratio)*sind(phi)^2)));

fprintf('------------------------------------------------------------\n');
fprintf(' Two-Gear Pair Design (with contact ratio & recommendation)\n');
fprintf('------------------------------------------------------------\n');
fprintf(' Module = %.2f mm | Pressure Angle = %.1f° | Profile Factor = %.1f\n', module, phi, k);
fprintf(' Desired Ratio = %.3f\n', Ratio);
fprintf(' Minimum Pinion Teeth (undercut limit): %d\n', Nmin);
fprintf(' Search Range: %d ≤ teeth ≤ %d\n', Nmin, Nmax);
fprintf(' Addendum = %.3f mm | Dedendum = %.3f mm\n', addendum, dedendum);
fprintf(' Strength level = %d (extra teeth = %d, percent = %.2f%%)\n', ...
    strength_level, extra_teeth_table(strength_level), percent_extra_table(strength_level)*100);
fprintf('------------------------------------------------------------\n');

%% -------------- MAIN SEARCH LOOP ----------------
solutions = []; counter = 0; iter = 0; found = false;
phi_rad = deg2rad(phi);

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

            % --- Contact ratio (transverse) ---
            % r_a = addendum circle radius = (d/2) + addendum
            % r_b = base circle radius = (d/2)*cos(phi)
            r_a1 = dp_pinion/2 + addendum;
            r_a2 = dp_gear/2   + addendum;
            r_b1 = (dp_pinion/2) * cos(phi_rad);
            r_b2 = (dp_gear/2)   * cos(phi_rad);

            % Avoid imaginary sqrt: clamp inside sqrt to >= 0
            term1_sq = max(0, r_a1^2 - r_b1^2);
            term2_sq = max(0, r_a2^2 - r_b2^2);
            term1 = sqrt(term1_sq);
            term2 = sqrt(term2_sq);

            % transverse contact ratio (Shigley standard form)
            contact_ratio = (term1 + term2 - C * sin(phi_rad)) / (pi * module * cos(phi_rad));

            % If contact_ratio negative or NaN, set to 0 to indicate no sustained contact
            if ~isfinite(contact_ratio) || contact_ratio < 0
                contact_ratio = 0;
            end

            counter = counter + 1;
            solutions(counter,:) = [pinion, gear, achievedRatio, error, dp_pinion, dp_gear, C, contact_ratio];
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
        'VariableNames', {'Pinion','Gear','Achieved_Ratio','Rel_Error','Dp_Pinion_mm','Dp_Gear_mm','C2C_mm','Contact_Ratio'});

    % Improve display formatting for contact ratio (show 2 decimals)
    resultsTable.Contact_Ratio = round(resultsTable.Contact_Ratio, 2);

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
    fprintf('  Achieved Ratio = %.4f (Rel Error = %.4f%%)\n', bestError(3), bestError(4)*100);
    fprintf('  Center Distance = %.3f mm\n', bestError(7));
    fprintf('  Contact Ratio = %.3f\n', bestError(8));
    fprintf('------------------------------------------------------------\n');
    fprintf(' Most Compact Combination:\n');
    fprintf('  Pinion = %d, Gear = %d\n', bestCompact(1), bestCompact(2));
    fprintf('  Achieved Ratio = %.4f (Rel Error = %.4f%%)\n', bestCompact(3), bestCompact(4)*100);
    fprintf('  Center Distance = %.3f mm\n', bestCompact(7));
    fprintf('  Contact Ratio = %.3f\n', bestCompact(8));
    fprintf('------------------------------------------------------------\n');
end

%% -------------- RECOMMENDED SELECTION FROM FEASIBLE COMBOS ----------------
if ~isempty(solutions)
    % Extract columns for readability
    pinion_teeth = solutions(:,1);
    gear_teeth   = solutions(:,2);
    ratio_actual = solutions(:,3);
    ratio_err    = solutions(:,4);
    contact      = solutions(:,8);

    % --- Define criteria ---
    contact_target = 1.2; % desired minimum for smooth operation
    tol_ratio = eps;     % ±1% tolerance around desired ratio

    % Recommended pinion range (based on strength level)
    fixed_extra = extra_teeth_table(strength_level);
    percent_extra = percent_extra_table(strength_level);
    rec_min_teeth = max(Nmin + fixed_extra, ceil(Nmin * (1 + percent_extra)));

    % Filter feasible solutions that satisfy:
    % - pinion >= recommended minimum
    % - contact ratio ≥ target
    % - ratio within tolerance
    feasible_recommended = solutions(...
        pinion_teeth >= rec_min_teeth & ...
        contact >= contact_target & ...
        abs((ratio_actual - Ratio)/Ratio) <= tol_ratio, :);

    fprintf(' Recommended Selection Criteria:\n');
    fprintf('  - Pinion ≥ %d (strength/longevity margin)\n', rec_min_teeth);
    fprintf('  - Contact Ratio ≥ %.2f\n', contact_target);
    fprintf('  - Ratio within ±%.2f%% of target\n', tol_ratio*100);
    fprintf('------------------------------------------------------------\n');

    if isempty(feasible_recommended)
        fprintf(' No feasible pair meets *all* criteria.\n');
        fprintf(' Suggest slightly increasing module or using compound train.\n');
    else
        % Among feasible ones, choose the one with the highest contact ratio / most compact
        [~, idx_bestCR] = max(feasible_recommended(:,8)); % max contact ratio
        [~, idx_compact] = min(sum(feasible_recommended(:,1:2),2)); % min total teeth

        bestRecommended_CR = feasible_recommended(idx_bestCR,:);
        bestRecommended_Compact = feasible_recommended(idx_compact,:);

        fprintf(' Recommended (highest contact ratio):\n');
        fprintf('  Pinion = %d | Gear = %d | Ratio = %.3f | CR = %.3f | C2C = %.2f mm\n', ...
            bestRecommended_CR(1), bestRecommended_CR(2), bestRecommended_CR(3), bestRecommended_CR(8), bestRecommended_CR(7));
        fprintf('------------------------------------------------------------\n');
        fprintf(' Recommended (most compact feasible):\n');
        fprintf('  Pinion = %d | Gear = %d | Ratio = %.3f | CR = %.3f | C2C = %.2f mm\n', ...
            bestRecommended_Compact(1), bestRecommended_Compact(2), bestRecommended_Compact(3), bestRecommended_Compact(8), bestRecommended_Compact(7));
        fprintf('------------------------------------------------------------\n');
        fprintf(' Notes:\n');
        fprintf('  • Choose the high-CR option for smooth operation and durability.\n');
        fprintf('  • Choose the compact one if space/weight/cost are more critical.\n');
        fprintf('  • Both options maintain the target ratio within ±%.2f%%.\n', tol_ratio*100);
        fprintf('------------------------------------------------------------\n');
    end
end
