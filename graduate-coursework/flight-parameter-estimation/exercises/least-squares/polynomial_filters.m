clear 
clc

n = input('Real Data Coefficient :  ');
m = input('Filter degree  :  ');
T=10;
ts=0.1;
N=0;
Sigma=1;
for i=0:ts:T
    N=N+1;
    t(N) = i;
    X1(N) = polyval(n , t(N));
    X(N) = X1(N) + randn * Sigma;
end
p = polyfit(t,X,m);
disp(['Coefficients of Filter :  ' num2str(p)])
XHat = polyval(p , t);

plot(t , X , 'o')
hold on 
plot(t , XHat , 'linewidth' , 3)

R1 = sum((XHat-X1).^2);
R2 = sum((XHat-X).^2);
disp(['R1= ' num2str(R1)]);
disp(['R2= ' num2str(R2)]);
