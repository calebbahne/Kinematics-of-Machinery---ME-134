%% ============================================================
%  REVERTED COMPOUND GEAR TRAIN SOLVER
%  Author: Your Name
%  Purpose: Find feasible pinion-gear combinations that achieve a
%  desired overall speed ratio for a *reverted compound* gear train.
%  ---------------------------------------------------------------
%  Gear train layout:
%
%        Input → (Pinion1 - Gear1) || (Pinion2 - Gear2) → Output
%
%  For a reverted compound train:
%     Center distance condition: (N1 + N2) = (N3 + N4)
%     Speed ratio: R = (Gear1 * Gear2) / (Pinion1 * Pinion2)
%  ============================================================

clear; clc; close all;

%% ------------------ USER INPUT SECTION -------------------------
Ratio = 10;          % Desired overall ratio (> 1, but > 10 practically)
Nmin  = 12;          % Minimum number of teeth on any gear
Nmax  = 120;         % Maximum number of teeth on any gear
eps   = 0.001;        % Initial allowable ratio error (1% tolerance)
maxIter = 10;        % Maximum iterations before relaxing tolerance further
% ----------------------------------------------------------------

fprintf('========================================================\n');
fprintf(' Reverted Compound Gear Train Solver\n');
fprintf(' Target Ratio = %.4f\n', Ratio);
fprintf('========================================================\n\n');

solutions = [];  % Store all feasible gear sets

%% ------------------ MAIN SOLVER LOOP ---------------------------
for iter = 1:maxIter
    fprintf('Iteration %d with tolerance ±%.4f\n', iter, eps);

    for N1 = Nmin:Nmax
        for N2 = Nmin:Nmax
            for N3 = Nmin:Nmax
                for N4 = Nmin:Nmax
                    % Center distance condition for reverted gear train
                    if (N1 + N2) ~= (N3 + N4)
                        continue;
                    end

                    % Calculate achieved ratio
                    R_actual = (N2 * N4) / (N1 * N3);

                    % Relative error
                    err = abs(R_actual - Ratio) / Ratio;

                    % Check if within tolerance
                    if err <= eps
                        totalTeeth = N1 + N2 + N3 + N4;
                        solutions = [solutions; N1 N2 N3 N4 R_actual err totalTeeth];
                    end
                end
            end
        end
    end

    if ~isempty(solutions)
        fprintf('Found %d feasible gear combinations:\n', size(solutions,1));
        disp(array2table(solutions, ...
            'VariableNames', {'Pinion1','Gear1','Pinion2','Gear2','Achieved_Ratio','Relative_Error','Total_Teeth'}));
        break; % Exit once solutions found within current tolerance
    else
        eps = eps * 2;  % Double tolerance if no solutions found
        fprintf('No combinations found. Increasing tolerance to ±%.4f\n\n', eps);
    end
end

if isempty(solutions)
    fprintf('No feasible solutions found after %d iterations.\n', maxIter);
    return;
end

%% ------------------ BEST MATCH SUMMARY --------------------------
% 1. Best (lowest ratio error)
[~, idxErr] = min(solutions(:,6));
bestError = solutions(idxErr,:);

% 2. Best (fewest total teeth)
[~, idxTeeth] = min(solutions(:,7));
bestCompact = solutions(idxTeeth,:);

fprintf('\n--------------------------------------------------------\n');
fprintf(' Best combination (lowest ratio error):\n');
fprintf('  Pinion1 = %d, Gear1 = %d, Pinion2 = %d, Gear2 = %d\n', ...
    bestError(1), bestError(2), bestError(3), bestError(4));
fprintf('  Achieved Ratio = %.4f (Error = %.4f%%)\n', ...
    bestError(5), bestError(6)*100);
fprintf('--------------------------------------------------------\n');
fprintf(' Most compact combination (fewest total teeth):\n');
fprintf('  Pinion1 = %d, Gear1 = %d, Pinion2 = %d, Gear2 = %d\n', ...
    bestCompact(1), bestCompact(2), bestCompact(3), bestCompact(4));
fprintf('  Achieved Ratio = %.4f (Error = %.4f%%, Total Teeth = %d)\n', ...
    bestCompact(5), bestCompact(6)*100, bestCompact(7));
fprintf('--------------------------------------------------------\n');
