(* H1 check on sphere: great circle through north-pole tilt *)
R=1; Zs[x_,y_]:=Sqrt[R^2-x^2-y^2];
a=0.7; (* great circle in plane z = a x tilted: points (cos t cosb, sin t, ...) *)
b=ArcTan[a]; c[t_]:={Cos[t] Cos[b], Sin[t]}; (* projection of great circle in plane z=tan(b) x *)
chk[t0_]:=Module[{x,y,g,gp,gpp,sp,T,nu,kap,grad,H,Zs1,Zss,Znu},
 g=c[t]; gp=D[g,t]; gpp=D[g,{t,2}];
 grad=D[Zs[x,y],{{x,y}}]; H=D[Zs[x,y],{{x,y},2}];
 {gp,gpp}={gp,gpp}/.t->t0; {x,y}=c[t0]; grad=grad; H=H;
 sp=Norm[gp]; T=gp/sp; nu={-T[[2]],T[[1]]};
 kap=(gp[[1]]gpp[[2]]-gp[[2]]gpp[[1]])/sp^3;
 Zs1=grad.T; Znu=grad.nu;
 (* Z_ss along unit-speed: d2/ds2 Z = T.H.T + grad.(curvature vector) *)
 Zss=T.H.T+grad.(kap nu);
 Znu Zss + kap(1+Zs1^2)];
Print["sphere great circle residuals: ", Table[chk[t0],{t0,{0.3,1.1,2.0}}]];
(* sanity: is lifted curve on plane z = a x ? i.e. great circle *)
Print["on sphere & plane: ", Table[With[{p=c[t]}, {Zs@@p - Tan[b] p[[1]]}],{t,{0.3,1.1}}]];
