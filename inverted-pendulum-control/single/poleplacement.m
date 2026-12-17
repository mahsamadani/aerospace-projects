clear all
clc

m_0 = 0.462;
m_1 = 0.23;
I = 9.6e-4;
j_r = 0.1886e-3;
l = 0.2;
R_p = 0.0355;
R_r = 1.9;
k_e = 13.4e-3;
k_t = 13.4e-3;
b_r = 0;
e3_T = [0 0 1 0];
theta_1 = 0;
theta_dot_1 = 0;
g = 9.8 ;

D = [(m_0+m_1) (m_1*l*cosd(theta_1)); (m_1*l*cosd(theta_1)) (m_1*(l^2)+I)];
diff_G = [ 0 0 ;0 -1*m_1*l*g*cosd(theta_1)];
H = [ 1 ; 0];
C = [0 -m_1*l*sind(theta_1)*theta_dot_1 ; 0 0];

A = [ zeros(2,2) eye(2) ; -1*inv(D)*diff_G zeros(2,2)];
B = [ zeros(2,1) ; inv(D)*H];


A_hat = inv(eye(4) + (j_r/R_p^2)*B*e3_T) * (A - ((k_t*k_e)/(R_r*(R_p^2))+b_r/R_p^2)*B * e3_T);
B_hat = ((k_t/(R_r*R_p)) * inv(eye(4) + (j_r/R_p^2)*B*e3_T) * B);

P = [ -1 -2 -3 -4]' ;
k = place(A_hat,B_hat,P);

% Parameter names used by the archived Simulink model.
l_1 = l;

% Closed-loop poles from the linearized model.
closed_loop_poles = sort(eig(A_hat - B_hat * k));
