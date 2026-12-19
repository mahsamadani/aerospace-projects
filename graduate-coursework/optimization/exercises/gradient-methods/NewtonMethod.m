%Newton Method

clc,clearvars,close all;

global NumFunc
NumFunc = 0;

%Parameters
R = 1; % Relaxation Factor
Epsilon = 1e-12;
X_old = [2
         4];
        
         
     
Iteration = 0;

for             i = 1:100
                G_old = GradientVector(X_old);
                 
   if          (norm(G_old) <= Epsilon)
                break;
   end
    
   J_old = HessianMatrix(X_old);
    
   X_new = X_old - (R * J_old \ G_old);
   X_old = X_new;
    
   Iteration = Iteration + 1;

end

   F_new = ObjFunc(X_new);     
   
fprintf('Number of Call Function = %g\n',NumFunc);
fprintf('Number of Iteration = %g\n',Iteration);
fprintf('Optimum Point Value = [%g ; %g]\n',X_new);
fprintf('Function Value at Optimum Point = %g\n',F_new);
