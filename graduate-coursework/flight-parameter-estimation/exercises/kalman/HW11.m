clc
clear

PHIS = input('PHIS :  ');
initP = input('First gusse of P: ');

% Zero Degree Kalman filter
% init
ts = 1;
NoiseSigma = 1;
phi_zero = 1;
P11_0(1) = initP;
H0=1;
R0=NoiseSigma^2;
Q0=PHIS*ts;

% Rikati 
for XN=1:100
    M0(XN) = phi_zero*P11_0(XN)*phi_zero'+Q0;
    K11_0(XN) = M0(XN)*H0' * inv(H0*M0(XN)*H0' + R0);
    P11_0(XN+1) = (1-K11_0(XN)*H0)*M0(XN);
end
SP11_zero = sqrt(P11_0);

% First Order Kalman filter
% init
Phi1 = [1 ts;0 1];
P1 = cell(100 , 1);
P1{1} = initP * eye(2);
H1=[1 0];
R1=NoiseSigma^2;
IDN = [1 0;0 1];
Q1=PHIS*[ts^3/3  ts^2/2;ts^2/2  ts];

% Rikati
for XN=1:100
    P11_1(XN) = P1{XN}(1,1);
    P22_1(XN) = P1{XN}(2,2);
    M1{XN} = Phi1*P1{XN}*Phi1'+Q1;
    K1{XN} = M1{XN}*H1' * inv(H1*M1{XN}*H1' + R1);
    K11_1(XN) = K1{XN}(1);
    K22_1(XN) = K1{XN}(2);
    P1{XN+1} = (IDN -K1{XN}*H1)*M1{XN};
end
SP11_1 = sqrt(P11_1);
SP22_1 = sqrt(P22_1);

% Second Degree Kalman filter
% init
Phi2 = [1 ts 0.5*ts^2;0 1 ts; 0 0 1];
P2 = cell(100 , 1);
P2{1} = initP * eye(3);
H2=[1 0 0];
R2=NoiseSigma^2;
IDN = [1 0 0;0 1 0; 0 0 1];
Q2 = PHIS*[ts^5/3  ts^4/2  ts^3/3;ts^4/2  ts^3/3  ts^2/3;ts^3/3  ts^2/3  ts];

% Rikati equations
for XN=1:100
    P11_1(XN) = P2{XN}(1,1);
    P22_2(XN) = P2{XN}(2,2);
    P33_2(XN) = P2{XN}(3,3);
    M_2{XN} = Phi2*P2{XN}*Phi2'+Q2;
    K2{XN} = M_2{XN}*H2' * inv(H2*M_2{XN}*H2' + R2);
    K11_2(XN) = K2{XN}(1);
    K22_2(XN) = K2{XN}(2);
    K33_2(XN) = K2{XN}(3);
    P2{XN+1} = (IDN -K2{XN}*H2)*M_2{XN};
end
SP11_2 = sqrt(P11_1);
SP22_2 = sqrt(P22_2);
SP33_2 = sqrt(P33_2);

% Results
figure
subplot(3,1,1)
semilogy(SP11_zero , 'LineWidth' , 2,'Color',[1,0,0.5])
hold on
semilogy(SP11_1 , 'LineWidth' , 2,'Color',[0,1,0.4])
hold on
semilogy(SP11_2 , 'LineWidth' , 2,'Color',[0.3,0,1])
xlabel('XN')
ylabel('SP11')
legend('zero','one','two')
t.FontSize = 25;
s.FontAngle = 'italic';
[t, s] = title(['\fontsize{16}initial value = '  num2str(initP)  '; PHIS = ' num2str(PHIS)] );

subplot(3,1,2)
semilogy(SP22_1 , 'LineWidth' , 2,'Color',[0.6,1,0])
hold on
semilogy(SP22_2 , 'LineWidth' , 2,'Color',[0,0,1])
xlabel('XN')
ylabel('SP22')
legend('one','two')

subplot(3,1,3)
semilogy(SP33_2 , 'LineWidth' , 2,'Color',[0,0.5,1])
xlabel('XN')
ylabel('SP33')
legend('two')
