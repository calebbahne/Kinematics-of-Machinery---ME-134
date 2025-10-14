%% AGMA_metric_wrapper.m
% Refactored AGMA-style gear check.
% User inputs are expected in METRIC (mm, kW, rpm). Internally the original
% empirical formulas (which were written in imperial units) are used by
% converting metric -> imperial, running calculations, and converting
% results back to SI for reporting.
%
% Notes:
%  - If true SI formulas are needed, replace Cp,
%    empirical constants, and formulas accordingly (see comments below).
%  - Safety factors (SF) are unitless — conversion doesn't change them.
% -------------------------------------------------------------------------

clear; clc;

%% --------------------- SECTION 1: USER INPUTS (METRIC) --------------------
% All inputs in SI units (documented)
% Geometry & teeth
Np = 24;                 % pinion teeth (count)
Ng = 88;                 % gear teeth (count)
dp_pin_mm = 19.05;       % pinion pitch diameter [mm] (0.75 in -> 19.05 mm)
dg_mm     = 69.85;       % gear pitch diameter [mm]  (2.75 in -> 69.85 mm)
F_mm      = 4.7625;      % face width [mm] (0.1875 in -> 4.7625 mm)

% Operating conditions
np_rpm = 1750;           % pinion speed [rpm]
ng_rpm = 465;            % gear speed [rpm]
H_hp   = 2;              % power input [hp] (kept to match original; you can use kW below)

% Material / strength parameters
HB      = 250;           % Brinell hardness (used for empirical strength eqns)
% NOTE: St and Sc here are empirical relations in psi based on HB in your
% original code. If you have material property data (E, nu, fatigue limits),
% replace these with proper values.

% Empirical geometry & factor placeholders (user should fix/validate these)
Jp = 0.36;               % bending geometry factor for pinion (use AGMA table or calc)
Jg = 0.43;               % bending geometry factor for gear
Cp_imperial = 2300;      % elastic coefficient [units consistent with original formula]
                         % (this was your value; it produces contact stress in psi)
Km = 1.6;                % load distribution factor
Ks = 1;                  % size factor
Kb = 1;                  % rim thickness factor
Ko = 1;                  % overload factor
KT = 1;                  % temp factor
KR = 1;                  % reliability factor
Cf = 1;                  % surface condition factor
CH = 1;                  % hardness ratio factor

% -------------------------------------------------------------------------
% If you prefer to give power in kW, convert:
% H_kW = 1.49296 * H_hp  (1 hp = 0.7457 kW). We'll keep H_hp since original formula uses hp.
% -------------------------------------------------------------------------

%% ----------------- SECTION 2: CONVERSIONS (METRIC -> IMPERIAL) ------------
% Define exact unit conversions
mm_per_in = 25.4;                % mm per inch
psi_to_MPa = 0.00689476;         % 1 psi = 0.00689476 MPa

% Convert geometry & face width to INCHES (because original formulas use inches)
dp_pin_in = dp_pin_mm / mm_per_in;    % pinion pitch diameter [in]
dg_in     = dg_mm     / mm_per_in;    % gear pitch diameter [in]
F_in      = F_mm      / mm_per_in;    % face width [in]

% Diametral pitch P (teeth per inch), same formula as original code
P = Np / dp_pin_in;   % [1/in] diametral pitch

% Gear ratio (module of gear to pinion) — retain your original name mG
mG = dg_in / dp_pin_in;

%% ---------------- SECTION 3: KINEMATICS & TRANSMITTED LOAD (imperial) -----
% Pitch-line velocity in ft/min (original formula)
V_ft_min = pi * np_rpm * dp_pin_in / 12;  % dp in in -> pi*np*dp/12 [ft/min]

% Transmitted load (original formula): Wt (lbs)
% Your original used Wt = H*33000 / V (H in hp, V in ft/min)
Wt_lbf = H_hp * 33000 / V_ft_min;   % [lbf]

% Number of cycles (original approach)
NCp = 4 * 52 * 5 * 8 * 60 * np_rpm;  % # cycles pinion (your original expression)
NCg = 4 * 52 * 5 * 8 * 60 * ng_rpm;  % # cycles gear

%% -------------------- SECTION 4: AGMA-STYLE FACTORS ------------------------
% Dynamic factor Kv (kept your empirical formulation). It expects V in ft/min.
% Your original:
%   B = 0.25*(12-Qv)^(2/3);
%   A = 50+56*(1-B);
%   Kv = ((A + sqrt(V))/A)^B
% We'll allow the user to change Qv at top if desired.

Qv = 6; % quality number (your input)
B = 0.25 * (12 - Qv)^(2/3);
A = 50 + 56 * (1 - B);
Kv = ((A + sqrt(V_ft_min)) / A)^B;   % dynamic factor (unitless)

% Other factors (user-supplied or placeholders)
Ks = Ks;
Km = Km;
Kb = Kb;
Ko = Ko;
Cf = Cf;
CH = CH;
KT = KT;
KR = KR;

%% ---------------------- SECTION 5: STRENGTH PARAMETERS ---------------------
% Empirical bending strength St and contact strength Sc (psi), your originals:
St_psi = 77.3 * HB + 12800;     % bending strength [psi]
Sc_psi = 322 * HB + 29100;      % contact strength [psi]

% Life-related factors (stress-cycle factors) - your empirical fits:
YNp = 1.3558 * (NCp)^(-0.0178);   % bending stress-cycle factor pinion
YNg = 1.3558 * (NCg)^(-0.0178);   % bending stress-cycle factor gear
ZNp = 1.4488 * (NCp)^(-0.023);    % contact stress-cycle factor pinion
ZNg = 1.4488 * (NCg)^(-0.023);    % contact stress-cycle factor gear

%% -------------------- SECTION 6: BENDING STRESSES (psi) -------------------
% Your bending stress formula (pinion and gear) preserved:
% Sbp = (Wt*Ko*Kv*Ks)*(P/F)*(Km*Kb)/Jp
Sbp_psi = (Wt_lbf * Ko * Kv * Ks) * (P / F_in) * (Km * Kb) / Jp;
Sbg_psi = (Wt_lbf * Ko * Kv * Ks) * (P / F_in) * (Km * Kb) / Jg;

% Bending safety factors (unitless)
SFp_bending = (St_psi * YNp) / (Sbp_psi * KT * KR);
SFg_bending = (St_psi * YNg) / (Sbg_psi * KT * KR);

%% ------------------- SECTION 7: CONTACT (HERTZ) STRESSES (psi) -----------
% Contact stress per your formula:
% Scp = Cp * sqrt( Wt*Ko*Kv*Ks*Km*Cf / (dp*F*I) )
% Compute I (your original expression)
phi_deg = 20;                 % pressure angle [deg] (user input earlier)
I = cosd(phi_deg) * sind(phi_deg) / 2 * mG / (mG + 1);

% Compute contact stresses (pinion and gear)
Scp_psi = Cp_imperial * sqrt( (Wt_lbf * Ko * Kv * Ks * Km * Cf) / (dp_pin_in * F_in * I) );
Scg_psi = Cp_imperial * sqrt( (Wt_lbf * Ko * Kv * Ks * Km * Cf) / (dg_in     * F_in * I) );

% Contact safety factors (unitless)
SHp_contact = (Sc_psi * ZNp * CH) / (Scp_psi * KT * KR);
SHg_contact = (Sc_psi * ZNg * CH) / (Scg_psi * KT * KR);

%% -------------------- SECTION 8: CONVERT RESULTS -> SI (MPa) -------------
% Convert stresses from psi to MPa for human-friendly SI reporting
Sbp_MPa  = Sbp_psi  * psi_to_MPa;
Sbg_MPa  = Sbg_psi  * psi_to_MPa;
Scp_MPa  = Scp_psi  * psi_to_MPa;
Scg_MPa  = Scg_psi  * psi_to_MPa;
St_MPa   = St_psi   * psi_to_MPa;
Sc_MPa   = Sc_psi   * psi_to_MPa;

%% -------------------- SECTION 9: REPORT / INTERPRETATION ------------------
fprintf('\n--- AGMA-style Gear Check (input units: mm, rpm, hp) ---\n');
fprintf('Pinion teeth: %d, Gear teeth: %d\n', Np, Ng);
fprintf('Pinion pitch dia = %.3f mm, Gear pitch dia = %.3f mm\n', dp_pin_mm, dg_mm);
fprintf('Face width = %.3f mm\n', F_mm);
fprintf('Pitch line speed = %.3f ft/min\n', V_ft_min);

fprintf('\n-- Loads (imperial) --\n');
fprintf('Transmitted load Wt = %.2f lbf\n', Wt_lbf);

fprintf('\n-- BENDING (psi & MPa) --\n');
fprintf('Pinion bending stress Sbp = %.2f psi  (%.3f MPa)\n', Sbp_psi, Sbp_MPa);
fprintf('Gear  bending stress Sbg = %.2f psi  (%.3f MPa)\n', Sbg_psi, Sbg_MPa);
fprintf('Allowable bending strength St = %.2f psi  (%.3f MPa)\n', St_psi, St_MPa);
fprintf('Bending SF (pinion) = %.3f\n', SFp_bending);
fprintf('Bending SF (gear ) = %.3f\n', SFg_bending);

fprintf('\n-- CONTACT (psi & MPa) --\n');
fprintf('Pinion contact stress Scp = %.2f psi  (%.3f MPa)\n', Scp_psi, Scp_MPa);
fprintf('Gear  contact stress Scg = %.2f psi  (%.3f MPa)\n', Scg_psi, Scg_MPa);
fprintf('Allowable contact strength Sc = %.2f psi  (%.3f MPa)\n', Sc_psi, Sc_MPa);
fprintf('Contact SF (pinion) = %.3f\n', SHp_contact);
fprintf('Contact SF (gear ) = %.3f\n', SHg_contact);

%% -------------------- SECTION 10: ADVICE BASED ON RESULTS ----------------
% Interpretations and recommended next steps:
% - If any SF < 1.0  -> immediate redesign/strong concern (fail).
% - If SF between 1.0 and ~1.5 -> marginal; consider design changes.
% - If SF >= 1.5 -> commonly acceptable for many applications (but depends on criticality).

reportCheck('Pinion bending', SFp_bending);
reportCheck('Gear  bending', SFg_bending);
reportCheck('Pinion contact', SHp_contact);
reportCheck('Gear  contact', SHg_contact);

fprintf('\nNotes / Next steps:\n');
fprintf(['- If bending controls (low SF bending): increase module/pitch diameter, increase face width, ' ...
    'increase core strength (material/heat treat), or reduce load.\n']);
fprintf(['- If contact controls (low SF contact): increase surface hardness (carburize/harden), ' ...
    'increase face width, improve lubrication, or improve geometry/I factor.\n']);
fprintf(['- Improve Kv and Km by using tighter gear quality, better mounting/alignment, crowning, ' ...
    'and stiffer shafts/bearings.\n']);
fprintf('- Replace placeholder Jp, Jg, Cp with AGMA/table-based values for higher accuracy.\n');

%% -------------------- HELPER FUNCTIONS -----------------------------------
function reportCheck(name, SF)
    % Simple helper to print pass/warn/fail.
    if SF < 1
        fprintf('>> %s: FAIL (SF = %.3f) - redesign required.\n', name, SF);
    elseif SF < 1.5
        fprintf('>> %s: WARNING (SF = %.3f) - marginal, consider changes.\n', name, SF);
    else
        fprintf('>> %s: OK (SF = %.3f).\n', name, SF);
    end
end