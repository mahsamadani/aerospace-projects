clc;
clear;
close all;

MyChart = readmatrix('factor_settings.csv', 'NumHeaderLines', 1);
X = zeros(27, size(MyChart, 2));
Y = zeros(27, 1);

for i = 1:27
    X(i, :) = MyChart(i, :);
    Y(i) = abs(ObjFunc(X(i, :)));
    disp(Y(i))
end

function y = ObjFunc(xx)
    %*********************** F4:RASTRIGINSFCN ************************
    % Compute the "Rastrigin" function.
    % The function is usually evaluated on the hypercube xi = [-5.12, 5.12]
    % Global Minimum: F(xx*)=0 , at xx*=(0,...,0)

    d = length(xx);
    sum = 0;
    for ii = 1:d
        xi = xx(ii);
        sum = sum + ((0.1*ii*xi)^2 - 10*cos(1*pi*xi) + (13-ii)/3*xi);
    end
    y = sum;
end
