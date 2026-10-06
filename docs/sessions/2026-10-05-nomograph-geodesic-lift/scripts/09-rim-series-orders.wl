(* Vertical-rim series Z = sum z_k(m) w^k, w = sqrt(log n): structure of each order (linear 1st-order ODE in the newest z_k),
   sequential solution with z1 = Exp[-1/(4m)], z2 = 0, homogeneous solutions, and kappa_g of truncations. *)
Xt[t_,m_]:=(Exp[2m t]-Exp[t])/(Exp[t]-1);
Yt[t_,m_]:=t Sqrt[Normal@Series[(Exp[2t]-Exp[2m t])(Exp[2m t]-1)/t^2,{t,0,8}]]/(Exp[t]-1);
X2=Normal@Series[Xt[t,m],{t,0,5}]/.t->w^2; Y2=Normal@Series[Yt[t,m],{t,0,5}]/.t->w^2;
K=5; Zs=Sum[z[k][m] w^k,{k,1,K}];
r={X2,Y2,Zs};
num=Det[{D[r,w],D[r,{w,2}],Cross[D[r,w],D[r,m]]}];
g=CoefficientList[Normal@Series[num,{w,0,K+1}],w];
(* structure of order w^(k+1): coefficient of z[k] and z[k]' *)
Do[e=g[[k+2]]; Print["order w^",k+1,": d/dz",k,"' = ",Simplify[D[e,z[k]'[m]],0<m<1],"   d/dz",k," = ",Simplify[D[e,z[k][m]],0<m<1],
   "   depends on higher z? ",Or@@Table[!FreeQ[e,z[j]],{j,k+1,K}]],{k,1,K}];
(* solve sequentially: z1 = Exp[-1/(4m)] (K=1), z2 = 0 (L=0), then z3, z4 with free constants *)
sol={z[1]->Function[m,Exp[-1/(4m)]],z[2]->Function[m,0]};
Do[e=Simplify[g[[k+2]]/.sol,0<m<1];
   s=DSolve[e==0,z[k][m],m]; Print["z",k,"(m) = ",Simplify[z[k][m]/.First[s],0<m<1]];
   AppendTo[sol,z[k]->Function[mm,Evaluate[(z[k][m]/.First[s])/.{C[1]->0,m->mm}]]],{k,3,4}];
(* homogeneous parts for general k: coefficient ratio *)
Do[e=g[[k+2]]; hom=Simplify[-(D[e,z[k][m]]/D[e,z[k]'[m]])/.sol,0<m<1];
   Print["homogeneous z",k," ~ ",Simplify[Exp[Integrate[hom,m]],0<m<1]],{k,2,5}];
(* residual check: truncation after z1..z4 *)
rr={X2,Y2,Sum[(z[k][m]/.sol) w^k,{k,1,4}]};
kg[m0_,w0_]:=Module[{rw=D[rr,w],nh},nh=Cross[rw,D[rr,m]];N[Det[{rw,D[rr,{w,2}],nh}]/(Norm[nh]Norm[rw]^3)/.{m->m0,w->w0},30]];
Print["kappa_g with z1..z4 at m=1/3, w=1e-1,1e-2,1e-3: ",Table[kg[1/3,w0],{w0,{10^-1,10^-2,10^-3}}]];
rr={X2,Y2,(z[1][m]/.sol) w};
Print["kappa_g with z1 only, same points:        ",Table[kg[1/3,w0],{w0,{10^-1,10^-2,10^-3}}]];
