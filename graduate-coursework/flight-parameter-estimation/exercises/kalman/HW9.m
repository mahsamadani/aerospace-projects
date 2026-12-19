clc
clear

% Zero Degree of kalman filter
% init
ts = 1;
NoiseSigma = 1;
phi_zero = 1;
P11_zero(1) = 99999999999;
H_zero=1;
R_zero=NoiseSigma^2;

% Rikati 
for XN=1:100
    M_zero(XN) = phi_zero*P11_zero(XN)*phi_zero'+0;
    K11_zero(XN) = M_zero(XN)*H_zero' * inv(H_zero*M_zero(XN)*H_zero' + R_zero);
    P11_zero(XN+1) = (1-K11_zero(XN)*H_zero)*M_zero(XN);
end
SP11_zero = sqrt(P11_zero);

% First Degree of kalman filter
% init
phi_one = [1 ts;0 1];
Pone = cell(100 , 1);
Pone{1} = 99999999999 * eye(2);
H_one=[1 0];
R_one=NoiseSigma^2;
IDN = [1 0;0 1];

% Rikati equations
for XN=1:100
    P11_one(XN) = Pone{XN}(1,1);
    P22_one(XN) = Pone{XN}(2,2);
    M_one{XN} = phi_one*Pone{XN}*phi_one'+0;
    K_one{XN} = M_one{XN}*H_one' * inv(H_one*M_one{XN}*H_one' + R_one);
    K11_one(XN) = K_one{XN}(1);
    K22_one(XN) = K_one{XN}(2);
    Pone{XN+1} = (IDN -K_one{XN}*H_one)*M_one{XN};
end
SP11_one = sqrt(P11_one);
SP22_one = sqrt(P22_one);

% Second Degree of kalman filter
% initialization
phi_two = [1 ts 0.5*ts^2;0 1 ts; 0 0 1];
P_two = cell(100 , 1);
P_two{1} = 99999999999 * eye(3);
H_two=[1 0 0];
R_two=NoiseSigma^2;
IDN = [1 0 0;0 1 0; 0 0 1];

% Rikati 
for XN=1:100
    P11_two(XN) = P_two{XN}(1,1);
    P22_two(XN) = P_two{XN}(2,2);
    P33_two(XN) = P_two{XN}(3,3);
    M_two{XN} = phi_two*P_two{XN}*phi_two'+0;
    K_two{XN} = M_two{XN}*H_two' * inv(H_two*M_two{XN}*H_two' + R_two);
    K11_two(XN) = K_two{XN}(1);
    K22_two(XN) = K_two{XN}(2);
    K33_two(XN) = K_two{XN}(3);
    P_two{XN+1} = (IDN -K_two{XN}*H_two)*M_two{XN};
end
SP11_two = sqrt(P11_two);
SP22_two = sqrt(P22_two);

% Results
figure
subplot(2,1,1)
semilogy(SP11_zero , 'LineWidth' , 2,'Color',[0,0.7,1])
hold on
semilogy(SP11_one , 'LineWidth' , 2,'Color',[0,1,0])
hold on
semilogy(SP11_two , 'LineWidth' , 2,'Color',[1,0,0])
xlabel('XN')
ylabel('SP11')
legend('zero','one','two')

subplot(2,1,2)
semilogy(SP22_one , 'LineWidth' , 2,'Color',[1,0.7,0])
hold on
semilogy(SP22_two , 'LineWidth' , 2,'Color',[0,0.4,1])
xlabel('XN')
ylabel('SP22')
legend('one','two')
