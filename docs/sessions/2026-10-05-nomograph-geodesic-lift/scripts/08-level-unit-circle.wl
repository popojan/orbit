(* Can the unit circle be a level curve of Z?
   (1) curvature of C_m at its start (smooth graph: level circle => Z_nu = 0 there, needs kappa = 0);
   (2) vertical rim: lift r(w,m) = (X(w^2,m), Y(w^2,m), a(m) w + b(m) w^2 + c(m) w^3 + ...), w = sqrt(log n);
       order-by-order geodesic condition det(r_w, r_ww, r_w x r_m) = 0. *)
Xt[t_,m_]:=(Exp[2m t]-Exp[t])/(Exp[t]-1);
Yt[t_,m_]:=t Sqrt[Normal@Series[(Exp[2t]-Exp[2m t])(Exp[2m t]-1)/t^2,{t,0,6}]]/(Exp[t]-1);
P[t_,m_]:={Xt[t,m],Yt[t,m]};
cr[t_,m_]:=Module[{p1=D[P[tt,m],tt],p2=D[P[tt,m],{tt,2}]},(p1[[1]]p2[[2]]-p1[[2]]p2[[1]])/(p1.p1)^(3/2)/.tt->t];
k0=FullSimplify[Limit[cr[t,m],t->0,Assumptions->0<m<1],0<m<1];
Print["kappa at start k0(m) = ",k0,"   (m=0.1,0.3,0.5,0.7,0.9: ",N[k0/.m->{0.1,0.3,0.5,0.7,0.9}],")"];

X2=Normal@Series[Xt[t,m],{t,0,4}]/.t->w^2; Y2=Normal@Series[Yt[t,m],{t,0,4}]/.t->w^2;
r={X2,Y2,a[m] w+b[m] w^2+c[m] w^3};
num=Det[{D[r,w],D[r,{w,2}],Cross[D[r,w],D[r,m]]}];
ser=Simplify[CoefficientList[Normal@Series[num,{w,0,4}],w],0<m<1];
Do[Print["w^",k-1,": ",ser[[k]]],{k,Length[ser]}];
Print["order w^2 (a != 0): a(m) = ",a[m]/.First@DSolve[ser[[3]]/a[m]==0,a[m],m]];
Print["order w^3 (a != 0): b(m) = ",Simplify[b[m]/.First@DSolve[ser[[4]]==0,b[m],m],0<m<1]];

(* numeric check: kappa_g / w^2 -> 0 for a = Exp[-1/(4m)], b = 0; stays finite for a = 1 *)
kg[aF_,m0_,w0_]:=Module[{rr,rw,rm,nh},
  rr={X2,Y2,aF[m] w}; rw=D[rr,w]; rm=D[rr,m]; nh=Cross[rw,rm];
  N[Det[{rw,D[rr,{w,2}],nh}]/(Norm[nh] Norm[rw]^3)/.{m->m0,w->w0},25]];
Do[Print["m=",m0,"  kappa_g/w^2 at w=1e-2,1e-3:  a=Exp[-1/(4m)]: ",
   Table[kg[Exp[-1/(4#)]&,m0,w0]/w0^2,{w0,{10^-2,10^-3}}],"   a=1: ",Table[kg[1&,m0,w0]/w0^2,{w0,{10^-2,10^-3}}]],
 {m0,{1/5,1/3,3/4}}];
