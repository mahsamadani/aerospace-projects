clc
clear

% kalman filter (zero degree)
% init
ts = 1;
NoiseSigma = 1;
phi = 1;
P(1) = 99999999999;
H=1;
R=NoiseSigma^2;

% Rikati
for XN=1:100
    M(XN) = phi*P(XN)*phi'+0;
    K(XN) = M(XN)*H' * inv(H*M(XN)*H' + R);
    P(XN+1) = (1-K(XN)*H)*M(XN);
end
SP = sqrt(P);
    
% least squares
PGM(1) = 99999999999;
for XN=1:100
    PGM(XN+1) = R/XN;
    KGM(XN) = 1/XN;
end
SPGM = sqrt(PGM);

figure;
subplot(2,2,1);
semilogy(SP,'LineWidth',2,'Color',[0.5,0,1] )
xlabel('XN')
ylabel('SP')
subplot(2,2,2);
semilogy(SPGM,'LineWidth',2,'Color',[1,0,0.5])
xlabel('XN')
ylabel('SPGM')
subplot(2,2,3);
semilogy(K,'LineWidth',2,'Color',[0.5,0,1])
xlabel('XN')
ylabel('K')
subplot(2,2,4);
semilogy(KGM,'LineWidth',2,'Color',[1,0,0.5])
xlabel('XN')
ylabel('KGM')
