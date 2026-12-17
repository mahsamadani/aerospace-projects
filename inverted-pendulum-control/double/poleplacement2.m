clear all
clc

m_0 = 0.956;
m_1 = 0.273;
m_2 = 0.233;
L_1 = 0.275;
l_1 = 0.2;
l_2 = 0.2;
I_1 = 9.6e-4;
I_2 = 2.5e-4;
j_r = 0.1886e-3;
R_p = 0.0355;
R_r = 1.9;
k_e = 13.4e-3*17;
k_t = 13.4e-3*17;
b_r = 0;
e4_T = [0 0 0 1 0 0 ];
theta_1 = 0;
theta_dot_1 = 0;
theta_2 = 0;
theta_dot_2 = 0;
g = 9.81 ;

d_1 = m_0+m_1+m_2 ;
d_2 = (m_1*l_1) +(m_2*L_1);
d_3 = m_2*l_2;
d_4 = (m_1*(l_1^2))+(m_2*(L_1^2))+I_1;
d_5 = m_2*L_1*l_2;
d_6 = (m_2*(l_2^2))+I_2;
f_1 = ((m_1*l_1)+(m_2*L_1))*g;
f_2 = m_2*l_2*g;

D = [ d_1 d_2*cosd(theta_1) d_3*cosd(theta_2); d_2*cosd(theta_1) d_4 d_5*cosd(theta_1 - theta_2) ; d_3*cosd(theta_2) d_5*cosd(theta_1 - theta_2) d_6];
diff_G = [ 0 0 0 ; 0 -f_1*cosd(theta_1) 0 ; 0 0 -f_2*cosd(theta_2)];
H = [ 1 ; 0 ; 0 ];
C = [0 -d_2*sind(theta_1)*theta_dot_1  -d_3*theta_dot_2*sind(theta_2) ; 0 0 d_5*theta_dot_2*sin(theta_1 - theta_2) ; 0 -d_5*theta_dot_1*sin(theta_1 - theta_2) 0];

A = [ zeros(3,3) eye(3) ; -1*inv(D)*diff_G zeros(3,3)];
B = [ zeros(3,1) ; inv(D)*H];


A_hat = inv(eye(6) + (j_r/R_p^2)*B*e4_T) * (A - ((k_t*k_e)/(R_r*(R_p^2))+b_r/R_p^2)*B * e4_T);
B_hat = ((k_t/(R_r*R_p)) * inv(eye(6) + (j_r/R_p^2)*B*e4_T) * B);

P = [ -1 -2 -3 -4 -5 -6]' ;
k = place(A_hat,B_hat,P);

% Parameter names used by the archived Simulink model.
L1 = L_1;
I1 = I_1;
I2 = I_2;

% Closed-loop poles from the linearized model.
closed_loop_poles = sort(eig(A_hat - B_hat * k));
