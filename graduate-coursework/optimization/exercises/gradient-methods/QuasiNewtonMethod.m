%Quasi-Newton Method

clc,clearvars,close all;

global NumFunc
NumFunc = 0;

R = 0.2; % Relaxation Factor
Epsilon = 1e-4;
X_old = [2
4];
        

G_old = GradientVector(X_old);
J_old = HessianMatrix(X_old);

Iteration = 0;

for             i = 1:100
                F_old = ObjFunc(X_old);
                
                X_new = X_old - (R * J_old \ G_old);
                G_new = GradientVector(X_new);
                
   if          (norm(G_new) <= Epsilon)
                break;
   end
    
   q = G_new - G_old;
   s = R * (X_new - X_old);
   J_new = (J_old + ((q * q') / (q' * s)) - ((J_old * (s * s') * J_old') / (s' * J_old * s)));
      
   X_old = X_new;
   G_old = G_new;
   J_old = J_new;
    
   Iteration = Iteration + 1;

end
 
   F_new = ObjFunc(X_new);
   
fprintf('Number of Call Function = %g\n',NumFunc);
fprintf('Number of Iteration = %g\n',Iteration);
fprintf('Optimum Point Value = [%g ; %g]\n',X_new);
fprintf('Function Value at Optimum Point = %g\n',F_new);
