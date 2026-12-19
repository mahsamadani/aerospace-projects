clc
clear all


Pass = {'1st';'2nd'};
Heading = {'North';'South'};
KIAS = [80;79];         %   knot
Altitude = [400;520];   %   ft
Time = [49.23;44.20];   %   sec
OAT = [65;67];          %   °F
table(Pass,Heading,KIAS,Altitude,Time,OAT)
Distance = 5906;        %   ft
rho0 = 0.002378;        %   slug/ft^3
R = 24.236;             %   in.Hg*ft^3/(slug*R)
P0 = 101325;            %   N/m^2
T0 = 15;                %   °C
%% Velocity Position Error
V1 = Distance/Time(1,1);    %   fps
V2 = Distance/Time(2,1);    %   fps
TAS =(V1+V2)/2;             %   fps
KTAS = TAS/1.689;           %   knot
Hp_av = mean(Altitude);     %   ft
T = mean(OAT)+459.7;        %   °R
P_Hp_av = 0.0002953*P0*(1-0.0065*(Hp_av*0.3048)/(T0+273.15)).^5.2561; % in.Hg
rho = P_Hp_av/(R*T);        % slug/ft^3 
sigma = rho/rho0;
KEAS = sqrt(sigma)*KTAS;
KCAS = KEAS;
deltaVp = mean(KIAS) - KCAS

%% Altitude Position Error
a_sl = 643.855*sqrt((T0+273.15)/273.15); % knots
deltaHp = (58.566/sigma)*(mean(KIAS)/a_sl)*(1+0.2*(mean(KIAS)/a_sl)^2)^2.5*deltaVp
Hp = Hp_av + deltaHp
