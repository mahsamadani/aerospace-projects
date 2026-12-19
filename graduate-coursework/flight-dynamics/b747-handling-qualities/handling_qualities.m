% Estimates for a Boeing 747-200 coursework case.

clc
clear
c = @cosd;
s = @sind;

% Configuration and Flight Condition
Cruise_Velocity = 765.0;
Dynamic_Pressure =  173.0;
Wing_Area = 6932.0;
Wing_mgc = 33.22;
Wing_Span = 220;

g = 32.174;
Mass = 636636/g;
I_xx = 18200000;
I_yy = 33100000;
I_zz = 49700000;
I_xz = 970000;
A1 = I_xz/I_xx;

alpha_1 = 2.4;
theta_1 = alpha_1;



% Longitudinal Aerodynamics Coefficents
CD_1 = 0.018;
CL_1  = 0.4187;
Cm_1  = -0.023;
CD_a = 0.298;
CD_u = -0.021;
CL_u = -0.775;
CL_a = 5.84;
CL_q = 14.85;
CL_adot = 0.0;
Cm_a = -2.4;
Cm_q = -36.85;
Cm_adot = 0.0;

% Lateral-Directional Aerodynamics Coefficents

Cl_b = -0.184;
Cl_p = -0.478;
Cl_r = 0.307;
CY_b = -0.42;
Cn_b = 0.171;
Cn_p = -0.009;
Cn_r = -0.480;

X_a = (-Dynamic_Pressure * Wing_Area * (CD_a - CL_1))/...
    Mass;

X_u = (-Dynamic_Pressure * Wing_Area * (2*CD_1 + CD_u))/ ...
    (Mass * Cruise_Velocity);

Z_u = (-Dynamic_Pressure * Wing_Area * (CL_u + 2*CL_1))/...
    (Mass * Cruise_Velocity);

Z_a = (-Dynamic_Pressure * Wing_Area * (CL_a + CD_1))/...
    (Mass);

Z_q = (-Dynamic_Pressure * Wing_Area * Wing_mgc * CL_q)/...
    (2*Mass*Cruise_Velocity);

Z_adot = (-Dynamic_Pressure * Wing_Area * Wing_mgc * CL_adot)/...
    (2*Mass*Cruise_Velocity);

M_a = (Dynamic_Pressure * Wing_Area * Wing_mgc * (Cm_a))/...
    (I_yy);

M_adot = (Dynamic_Pressure * Wing_Area * Wing_mgc^2 * Cm_adot)/...
    (2*I_yy * Cruise_Velocity);

M_q = (Dynamic_Pressure * Wing_Area * Wing_mgc^2 * Cm_q)/...
    (2*I_yy * Cruise_Velocity);


Y_b = (Dynamic_Pressure * Wing_Area * (CY_b))/...
    Mass;

L_b = (Dynamic_Pressure * Wing_Area * Wing_Span * (Cl_b))/...
    (I_xx);

L_p = (Dynamic_Pressure * Wing_Area * Wing_Span^2 * Cl_p)/...
    (2*I_xx * Cruise_Velocity);

L_r = (Dynamic_Pressure * Wing_Area * Wing_Span^2 * Cl_r)/...
    (2*I_xx * Cruise_Velocity);

N_b = (Dynamic_Pressure * Wing_Area * Wing_Span * (Cn_b))/...
    (I_zz);

N_p = (Dynamic_Pressure * Wing_Area * Wing_Span^2 * Cn_p)/...
    (2*I_zz * Cruise_Velocity);

N_r = (Dynamic_Pressure * Wing_Area * Wing_Span^2 * Cn_r)/...
    (2*I_zz * Cruise_Velocity);

Omega_n_SP = sqrt((Z_a * M_q)/Cruise_Velocity - M_a)
Zeta_SP    = -(M_q + Z_a/Cruise_Velocity + M_adot)/(2*Omega_n_SP)
 Omega_n_PH = sqrt(-g*Z_u/Cruise_Velocity)
 Zeta_PH    = -X_u/(2*Omega_n_PH)

Omega_n_Dt = sqrt(N_b + (Y_b*N_r)/Cruise_Velocity)
Zeta_Dt    = -(N_r + Y_b/Cruise_Velocity)/(2*Omega_n_Dt)
s_Spiral = (L_b*N_r - N_b*L_r)/(L_b + N_b*A1)
s_Roll   = L_p

% Short Period

if Zeta_SP <= 2.0 && Zeta_SP>=0.3
    disp("Level 1 ShortPeriod")
elseif Zeta_SP <= 2.0 && Zeta_SP>=0.2
    disp("Level 2 ShortPeriod")
elseif Zeta_SP >=0.15
    disp("Level 3 ShortPeriod")
end
% Phugoid

T2_PH = -log(2)/(-Zeta_PH * Omega_n_PH);
if Zeta_PH >= 0.04
    disp("Level 1 Phugoid")
elseif Zeta_PH >=0
    disp("Level 2 Phugoid")
elseif T2_PH>=55
    disp("Level 3 Phugoid")
end
%Dutch Roll

if Zeta_Dt >= 0.08 && Zeta_Dt*Omega_n_Dt >= 0.15 && Omega_n_Dt >= 0.4
    disp("Level 1 DutchRoll")
elseif Zeta_Dt >= 0.02 && Zeta_Dt*Omega_n_Dt >= 0.05 && Omega_n_Dt >= 0.4
    disp("Level 2 DutchRoll")

elseif Zeta_Dt >= 0.0 && Omega_n_Dt >= 0.4
    disp("Level 3 DutchRoll")
else
    disp("Under Level 3")
end
% Spiral
T_S = 1/s_Spiral;
if T_S > 0
    if T_S >= 20
        disp("Level 1 Spiral")
    elseif T_S >= 8
        disp("Level 2 Spiral")
    elseif T_S >= 4
        disp("Level 3 Spiral")
    end
else
    disp("Level 1 Spiral")
end
% Roll
T_R = -1/s_Roll;

if T_R <= 1.4
    disp("Level 1 PureRoll")
elseif T_R <= 3
    disp("Level 2 PureRoll")
elseif T_R <= 10
    disp("Level 3 PureRoll")
end
