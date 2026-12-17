

function [phi_h, psi_h , Re_h , phi_t , psi_t , Re_t , r_m , r_t , r_h ,RPM , P_O2 , h , chord , N , Axial_Gap_m,  Axial_Length_m , Cx , U_s , DF_s , DH_s , a1_s , a2_s , b1_s , b2_s ,C1_s , C2_s , W1_s , W2_s , Mach1_s , sigma_s , space_s , tetha_s]...
    =mid_stage(gamma , Cp , R_gas , G , m_dot , delta_TO_s , T_O1 , P_O1 , PR_s1 , phi_m , Re_m , psi_m , landa)

%% alpha1 , alpha2 , beta1 , beta2
   b2_m=atand((Re_m-psi_m)/(2*phi_m));
   a1_m=atand(tand(b2_m)-(Re_m-0.5)/(phi_m/2));
   a2_m=atand((psi_m/phi_m)+tand( a1_m));
   b1_m=atand((psi_m+Re_m)/(2*phi_m));
 
 %% Cx , U_m
   Cx=sqrt(phi_m*Cp*delta_TO_s/landa/(tand(a2_m)-tand(a1_m)));
   U_m=Cx/phi_m;
   
 %% C1 , C2 , W1 , W2
   C1_m=Cx/cosd(a1_m);
   C2_m=Cx/cosd(a2_m);
   W1_m=Cx/cosd(b1_m);
   W2_m=Cx/cosd(b2_m);
 %% T1 , P1 , rho1
   T1_m=T_O1-(C1_m^2)/(2*Cp);
   P1=P_O1/((T_O1/T1_m)^(1/G));
   rho1=P1*1000/R_gas/T1_m;
%% r_m , r_h , r_t , DF , DH , RPM
%%z=(r_t^2 - r_h^2)
   z = m_dot/(Cx*3.14*rho1);
   r_h = sqrt(z/3);
   r_t = 2*r_h;
   r_m = (r_h + r_t)/2;
   DH_m = W2_m/W1_m;
   DF_m = 0.45;
   sigma_m=cosd(b1_m)*(tand(b1_m)-tand(b2_m))/2/(DF_m+DH_m-1);
   RPM=U_m/2/(3.14/60)/r_m;

%% Mach relative
   a_m=sqrt(gamma*R_gas*T1_m);
   Mach1_m=W1_m/a_m;
   P_O2=P_O1*PR_s1;
%%
 h = r_t - r_h;
 chord=h/3;
 space_m=chord/sigma_m;
 tetha_m=space_m/r_m;
 N=ceil(2*3.14/space_m); %%blades number
 Axial_Gap_m=0.25*chord;
 Axial_Length_m=2*chord+2*Axial_Gap_m;
 
%% Tip calculation
 
  a1_t=atand(r_m*Cx*tand(a1_m)/(r_t*Cx));
  a2_t=atand(r_m*Cx*tand(a2_m)/(r_t*Cx));
  U_t=r_t/r_m*(U_m);
  b1_t=atand((U_t-Cx*tand(a1_t))/Cx);
  b2_t=atand((U_t-Cx*tand(a2_t))/Cx);
  phi_t=Cx/U_t;
  psi_t=delta_TO_s/(U_t^2);
  
   C1_t=Cx/cosd(a1_t);
   C2_t=Cx/cosd(a2_t);
   W1_t=Cx/cosd(b1_t);
   W2_t=Cx/cosd(b2_t);
   
   T1_t=T_O1-(C1_t^2)/(2*Cp);
   a_t=sqrt(gamma*R_gas* T1_t);
   Mach1_t=W1_t/a_t;
   
   DF_t=0.5;
   DH_t=W2_t/W1_t;
   sigma_t=cosd(b1_t)*(tand(b1_t)-tand(b2_t))/2/(DF_t+DH_t-1);
   space_t=chord/sigma_t;
   tetha_t=space_t/r_t;
   
 %% Hub calculation
 
     a1_h=atand(r_m*Cx*tand(a1_m)/(r_h*Cx));
     a2_h=atand(r_m*Cx*tand(a2_m)/(r_h*Cx));
     U_h=r_h/r_m*(U_m);
     b1_h=atand((U_h-Cx*tand(a1_h))/Cx);
     b2_h=atand((U_h-Cx*tand(a2_h))/Cx);
     phi_h=Cx/U_h;
     psi_h=delta_TO_s/(U_h^2);
     
     C1_h=Cx/cosd(a1_h);
     C2_h=Cx/cosd(a2_h);
     W1_h=Cx/cosd(b1_h);
     W2_h=Cx/cosd(b2_h);
     
     T1_h=T_O1-(C1_h^2)/(2*Cp);
     a_h=sqrt(gamma*R_gas* T1_h);
     Mach1_h=W1_h/a_h;
     
     DF_h=0.45;
     DH_h=W2_h/W1_h;
     sigma_h=cosd(b1_h)*(tand(b1_h)-tand(b2_h))/2/(DF_h+DH_h-1);
     space_h=chord/sigma_h;
     tetha_h=space_h/r_h;
     
  %% 
   No=(r_m*Cx*tand(a1_m)+r_m*Cx*tand(a2_m))/(2*(U_m/r_m));
   Re_h=1-No/(r_h^2);
   Re_t=1-No/(r_t^2);
   
  %% Matrixs
   DF_s = [DF_h,DF_m,DF_t];
   DH_s = [DH_h,DH_m,DH_t];
   a1_s = [a1_h,a1_m,a1_t];
   a2_s = [a2_h,a2_m,a2_t];
   b1_s = [b1_h,b1_m,b1_t];
   b2_s = [b2_h,b2_m,b2_t];
   C1_s = [C1_h,C1_m,C1_t];
   C2_s = [C2_h,C2_m,C2_t];
   W1_s = [W1_h,W1_m,W1_t];
   W2_s = [W2_h,W2_m,W2_t];
   Mach1_s = [Mach1_h,Mach1_m,Mach1_t];
   sigma_s = [sigma_h,sigma_m,sigma_t];
   space_s = [space_h,space_m,space_t];
   tetha_s = [tetha_h,tetha_m,tetha_t];
   U_s = [U_h,U_m,U_t];
   R_s = [r_h,r_m,r_t];
   phi_s=[phi_h,phi_m,phi_t];
   psi_s=[psi_h,psi_m,psi_t];
   Re_s=[Re_h,Re_m,Re_t];
   %% plots
   
figure()
  hold on
  plot(R_s,a1_s,'r','linewidth',1.3);
  plot(R_s,a2_s,'k','linewidth',1.3);
  plot(R_s,b1_s,'g','linewidth',1.3);
  plot(R_s,b2_s,'b','linewidth',1.3);
  xlabel('r / r_t');
  ylabel('Flow Angles');
  title('Flow Angle Changes at 1st Stage');
  legend('alpha_1','alpha_2','betha_1','betha_2','location','bestoutside');
  grid on
  
figure()
  hold on
  plot(R_s,C1_s,'r','linewidth',1.3);
  plot(R_s,C2_s,'k','linewidth',1.3);
  plot(R_s,W1_s,'g','linewidth',1.3);
  plot(R_s,W2_s,'b','linewidth',1.3);
  xlabel('r / r_t');
  ylabel('Flow Velocities');
  title('Flow Velocity Changes at 1st Stage');
  legend('C_1','C_2','W_1','W_2','location','bestoutside');
  grid on
  
  
figure()
  hold on
  plot(R_s,phi_s,'r','linewidth',1.3);
  plot(R_s,psi_s,'b','linewidth',1.3);
  plot(R_s,Re_s,'g','linewidth',1.3);
  xlabel('r / r_t');
  ylabel('');
  title('Phi, Psi & Reaction Changes at 1st Stage');
  legend('Phi','Psi','Reaction','location','bestoutside');
  grid on
  
figure()
  hold on
  plot(R_s,Mach1_s,'r','linewidth',1.3);
  plot(R_s, DH_s,'k','linewidth',1.3);
  plot(R_s,DF_s,'g','linewidth',1.3);
  plot(R_s,sigma_s,'b','linewidth',1.3);
  xlabel('r / r_t');
  ylabel('');
  title('Relative Mach, De-Haller No., Diffusion Factor & Solidity Changes at Stage');
  legend('Relative Mach','De-Haller No.','Diffusion Factor','Rotor Solidity','location','bestoutside');
  grid on
  
end 