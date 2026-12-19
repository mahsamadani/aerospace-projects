clc
clear
syms a0 a1 a2 a3 a4 

k=1:4;
ts=1;
t=(k-1)*ts;
XTrue = [1.2 , 0.2 , 2.9 , 2.1];
Order = input('order for solve :   ');

switch Order
    case 0
        XApproximate = ones(1,length(t)) * a0;
        R = sum((XApproximate - XTrue).^2);
        eq(1) = diff(R , 'a0') ==0;
        S = solve(eq , (a0));

    case 1
        XApproximate = a0 + a1*t;
        R = sum((XApproximate - XTrue).^2);
        eq(1) = diff(R , 'a0') ==0;
        eq(2) = diff(R , 'a1') ==0;
        S = solve(eq , [a0 a1]);
    case 2
        XApproximate = a0 + a1*t + a2*t.^2;
        R = sum((XApproximate - XTrue).^2);
        eq(1) = diff(R , 'a0') ==0;
        eq(2) = diff(R , 'a1') ==0;
        eq(3) = diff(R , 'a2') ==0;
        S = solve(eq , [a0 a1 a2]);
    case 3
        XApproximate = a0 + a1*t + a2*t.^2 + a3*t.^3;
        R = sum((XApproximate - XTrue).^2);
        eq(1) = diff(R , 'a0') ==0;
        eq(2) = diff(R , 'a1') ==0;
        eq(3) = diff(R , 'a2') ==0;
        eq(4) = diff(R , 'a3') ==0;
        S = solve(eq , [a0 a1 a2 a3]);
    case 4
        XApproximate = a0 + a1*t + a2*t.^2 + a3*t.^3+ a4*t.^4;
        R = sum((XApproximate - XTrue).^2);
        eq(1) = diff(R , 'a0') ==0;
        eq(2) = diff(R , 'a1') ==0;
        eq(3) = diff(R , 'a2') ==0;
        eq(4) = diff(R , 'a3') ==0;
        eq(5) = diff(R , 'a4') ==0;
        S = solve(eq , [a0 a1 a2 a3 a4]);
end

if ~isempty(fieldnames(S))
    for i=0:length(fieldnames(S))-1
        disp(['a' num2str(i) ' = ' , num2str(double(eval(['S.a' num2str(i)])))])
        R = subs(R ,eval(['a' num2str(i)]) , double(eval(['S.a' num2str(i)])));
    end
else
    disp(['a0' , ' = ' , num2str(double(S))])
    R =subs(R ,a0 , double(S));
end
disp(['Residue = ' num2str(double(R))])
