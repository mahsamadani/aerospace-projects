%%%.....Quadratic Interpolation Method.....%%%

clc,clear,close all;
%%
%%%.....Variable.....%%%
epsilon = 1e-3;
nMax = 5;
%%
%%%.....equation.....%%
f = @(Landa) Landa.^5 + 3 * Landa.^2 - 2 * Landa .* exp(0.5 .* Landa);
%%
%%%.....3 Points Evaluation.....%%%

A = -1;
C = 1;
B = (A + C) / 2;

f_A = f(A);
f_B = f(B);
f_C = f(C);

a = (f_A * B * C * (C - B) + f_B * C * A * (A - C) + f_C * A * B * (B - A)) / ((A - B) * (B - C) * (C - A));
b = (f_A * (B^2 - C^2) + f_B * (C^2 - A^2) + f_C * (A^2 - B^2)) / ((A - B) * (B - C) * (C - A));
c = - (f_A * (B - C) + f_B * (C - A) + f_C * (A - B)) / ((A - B) * (B - C) * (C - A));

Landa_Star = - b / (2 * c);

%%
%%%.....Condition 1 : The Maximum Number of Call Funtion is Equal to nMax .....%%%
F = f(Landa_Star);
for              numfunc = (1 : nMax)
    
    if          (F < f_B) && (Landa_Star > B)
                 A = B;
                 B = Landa_Star;

    elseif      (F > f_B) && (Landa_Star > B)
                 C = Landa_Star;
          
    elseif      (F < f_B) && (Landa_Star < B)
                 B = Landa_Star;
                 C = B;
          
    elseif      (F > f_B) && (Landa_Star < B)
                 A = Landa_Star;
       
    end


    f_A = f(A);
    f_B = f(B);
    f_C = f(C);
    
    
    a = (f_A * B * C * (C - B) + f_B * C * A * (A - C) + f_C * A * B * (B - A)) / ((A - B) * (B - C) * (C - A));
    b = (f_A * (B^2 - C^2) + f_B * (C^2 - A^2) + f_C * (A^2 - B^2)) / ((A - B) * (B - C) * (C - A));
    c = - (f_A * (B - C) + f_B * (C - A) + f_C * (A - B)) / ((A - B) * (B - C) * (C - A));
%%    
%%%.....Condition 2 : The Difference of Two Consecutive Values Landa_star .....%%%
   
    Landa_Star_Tilda = - b / (2 * c);
    Condition2 = abs(Landa_Star - Landa_Star_Tilda);
    Landa_Star = Landa_Star_Tilda;
%%
%%%.....Condition 3 : The Difference Between the Value of the Function F and H .....%%%
    
    F = f(Landa_Star);
    H = a + (b * Landa_Star) + (c * Landa_Star^2);
    Condition3 = abs(H - F);

    
    if          (numfunc + 1 >= nMax)
                 disp('Message : The code is stopped with the nMax condition.')
                 break;
    end
 
    if          (Condition3 <= epsilon) || (Condition2 <= epsilon)
                 disp('Message : The code is stopped with the Convergence condition.')
                 break;       
    end
    
end
%%
%%%.....Results.....%%%

fprintf('Number of Call Function = %g\n',numfunc + 1);
fprintf('Optimum Point Value = %g\n',Landa_Star);
fprintf('Function Value at Optimum Point = %g\n',f(Landa_Star));
