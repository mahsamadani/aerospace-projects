clear all
close all
clc

%%% Sea Level Conditions 
P0 = 101325; % N/m^2
T0 = 15; % °C
a0 = 341.294; %m/sec
g0 = 9.80665; % m/sec^2
h_ft = 100000:-1000:-1000;
h_ft = h_ft';
h = 0.3048 * h_ft;  % meter 
P11 = 22632; % Pa
T11 = 273.15-56.5; % K
h11 = 11000; % m
R = 287; % J/kg.K

for i=1:102
    
    if h(i,1)< 11000 %%% 
        T(i,1) = T0 -6.5*h(i,1)/1000;  %°C
        P(i,1) = P0*(1-0.0065*h(i,1)/(T0+273.15)).^5.2561; % Pa
        
    else 
        T(i,1) = -56.5; %°C
        P(i,1)= P11*exp(-g0/(R*T11)*(h(i,1)-h11)); % Pa
 
    end
    rho(i,1) = P(i,1)/(R*(T(i,1)+273.15)); % kg/m^3
    if h(i,1)==0
        rho0 = rho(i,1); % kg/m^3
    end
    a(i,1) = 643.855*sqrt((T(i,1)+273.15)/273.15); % knots
end

h11 = 11000/0.3048*ones(102,1); % ft
plot(T,h11,'--')
hold on
plot(T,h_ft)
xlabel('Temperature (°C)')
ylabel('Altitude (ft)')

hold on

delete *.xlsx
filename = 'International Standard Atmosphere Table.xlsx';

data = [h_ft,T,P/100,P*0.000145038,P*0.0002953,P/P0,rho/rho0,a,h];     %Sample 2-dimensional data
data_cells=num2cell(data);     %Convert data to cell array
col_header={'Altitude(feet)','TEMP.(°C)','PRESSURE (hPa)',...
    'PRESSURE (PSI)','PRESSURE (In.Hg)','PRESSURE RATIO delta= P/P0',...
    'DENSITY sigma = rho/rho0','Speed of Sound (kt)','Altitude(meter)'};     %Row cell array (for column labels)
output_matrix=[col_header; data_cells];     %Join cell arrays
xlswrite(filename,output_matrix);     %Write data and both headers
