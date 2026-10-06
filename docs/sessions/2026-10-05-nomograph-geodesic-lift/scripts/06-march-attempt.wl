(* Backward-Euler + Newton march in m, extrapolation BCs (Delta^3 Z = 0) at both ends.
   Usage: wolframscript -file 06-march-attempt.wl <lambda> <grid points> <dm>, e.g. 1 121 0.001.
   Initial profile on C_{0.05}: lambda * s^2 (s = arclength). Stops where Z_ss changes sign. *)
X[t_,m_]:=(Exp[2m t]-Exp[t])/(Exp[t]-1); Y[t_,m_]:=Sqrt[(Exp[2t]-Exp[2m t])(Exp[2m t]-1)]/(Exp[t]-1);
coef=Module[{Pt,Ptt,Pm,v,T,nu},Pt=D[{X[t,m],Y[t,m]},t]; Ptt=D[{X[t,m],Y[t,m]},{t,2}]; Pm=D[{X[t,m],Y[t,m]},m];
  v=Sqrt[Pt.Pt]; T=Pt/v; nu={-T[[2]],T[[1]]}; {v, T.Ptt, (Pt[[1]]Ptt[[2]]-Pt[[2]]Ptt[[1]])/v^3, Pm.T, Pm.nu}];
cf=Compile[{{t,_Real},{m,_Real}},Evaluate[coef],RuntimeAttributes->{Listable}];
{lam,nn,dm}=ToExpression/@$ScriptCommandLine[[2;;4]];
t0=0.05; t1=3.0; m0=0.05; m1=0.495; h=(t1-t0)/(nn-1); ts=N@Table[t0+(i-1)h,{i,nn}]; in=ts[[2;;-2]];
coefs[m_]:=Transpose[cf[in,m]];
RJ[z_,c_]:=Module[{v,vt,k,A,B,a,b,zs,zss,R,Ra,Rb},{v,vt,k,A,B}=c;
  a=(z[[3;;]]-z[[;;-3]])/(2h); b=(z[[3;;]]-2z[[2;;-2]]+z[[;;-3]])/h^2;
  zs=a/v; zss=(b-a vt/v)/v^2;
  R=A zs-B k(1+zs^2)/zss;
  Ra=A/v-B k(2zs/(v zss)+(1+zs^2) vt/(zss^2 v^3));
  Rb=B k(1+zs^2)/(zss^2 v^2);
  {R,-Ra/(2h)+Rb/h^2,-2Rb/h^2,Ra/(2h)+Rb/h^2,zss}];
ext[z_]:=Module[{w=z},w[[1]]=3w[[2]]-3w[[3]]+w[[4]];w[[-1]]=3w[[-2]]-3w[[-3]]+w[[-4]];w];
step[zold_,mnew_]:=Module[{z=zold,c=coefs[mnew],r,lo,di,up,F,Jac,dz,it=0,ni=nn-2},
  While[True,
   z=ext[z]; {r,lo,di,up}=RJ[z,c][[1;;4]];
   F=z[[2;;-2]]-zold[[2;;-2]]-dm r;
   Jac=Normal@SparseArray[{Band[{1,1}]->1-dm di,Band[{2,1}]->-dm lo[[2;;]],Band[{1,2}]->-dm up[[;;-2]]},{ni,ni}];
   Jac[[1,1;;3]]+=-dm lo[[1]]{3,-3,1}; Jac[[ni,ni;;ni-2;;-1]]+=-dm up[[-1]]{3,-3,1};
   dz=LinearSolve[SparseArray[Jac],-F]; z[[2;;-2]]+=dz; it++;
   If[Max[Abs[dz]]<10^-12||it>30,Break[]]];
  {ext[z],it}];
sarc=NDSolveValue[{s'[t]==cf[t,m0][[1]],s[t0]==0},s,{t,t0,t1}];
z=lam (sarc/@ts)^2; m=m0; snaps={{m,z}}; maxit=0;
While[m<m1-10^-9,
  {z,it}=step[z,m+dm]; m+=dm; maxit=Max[maxit,it];
  If[!VectorQ[z,NumericQ]||Max[Abs[z]]>10^6,Print["BLOWUP at m=",m];Break[]];
  With[{q=RJ[z,coefs[m]][[5]]},If[Min[q] Max[q]<0,Print["Z_ss sign change at m=",m," t-range of wrong sign: ",MinMax[Pick[in,Sign[q],-Sign[Median[q]]]]];Break[]]];
  If[Abs[m/0.01-Round[m/0.01]]<10^-6,AppendTo[snaps,{m,z}]]];
zssAll=Flatten[Table[RJ[s[[2]],coefs[s[[1]]]][[5]],{s,snaps}]];
Print["lam=",lam," nn=",nn," dm=",dm,": reached m=",m,"  max Newton its=",maxit,"  Z_ss range=",MinMax[zssAll]];
Print["Z at t=",ts[[Round[{0.25,0.5,0.75}(nn-1)]+1]]," for m=0.05,0.25,0.45: ",
  Table[Interpolation[Transpose[{ts,Last[Select[snaps,Abs[#[[1]]-mm]<10^-6&]][[2]]}]][#]&/@{0.7875,1.525,2.2625},{mm,{0.05,0.25,0.45}}]];
Print["max |Delta^4 Z| per snapshot (oscillation check): ",Max[Abs[Differences[#[[2]],4]]]&/@snaps[[{1,21,-1}]]];
