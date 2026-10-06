(* Convergence of the vertical-rim series Z = sum_k z_k(m) w^k, w = Sqrt[Log[n]].
   Numeric truncated-series arithmetic at each m: the order-w^(k+1) coefficient of
   det(r_w, r_ww, r_w x r_m) is linear in z_k' -> solve sequentially, integrate in m from m = 1/2.
   Usage: wolframscript -file 11-rim-series-convergence.wl <K>   (e.g. 31) *)
KK=ToExpression[If[Length[$ScriptCommandLine]>1,$ScriptCommandLine[[2]],"31"]];
T=Ceiling[(KK+4)/2];
Xt=(Exp[2m t]-Exp[t])/(Exp[t]-1);
Yt=t Sqrt[Normal@Series[(Exp[2t]-Exp[2m t])(Exp[2m t]-1)/t^2,{t,0,2T+2}]]/(Exp[t]-1);
cx=CoefficientList[Normal@Series[Xt,{t,0,T}],t]; cy=CoefficientList[Normal@Series[Yt,{t,0,T}],t];
(* coefficients in w: X = sum cx[j] w^(2j) *)
toW[c_]:=Module[{v=ConstantArray[0,2Length[c]-1]},v[[1;;;;2]]=c;v];
pX=toW[cx]; pY=toW[cy]; pXm=D[pX,m]; pYm=D[pY,m];
fX=Compile[{{m,_Real}},Evaluate[N[pX]]]; fY=Compile[{{m,_Real}},Evaluate[N[pY]]];
fXm=Compile[{{m,_Real}},Evaluate[N[pXm]]]; fYm=Compile[{{m,_Real}},Evaluate[N[pYm]]];
L=KK+3;  (* polynomial length kept: degrees 0..KK+2 *)
pad[v_]:=PadRight[v,L][[1;;L]];
mul[a_,b_]:=ListConvolve[a,b,{1,1},0][[1;;L]];
der[a_]:=pad[Rest[a] Range[Length[a]-1]];
cross[{a1_,a2_,a3_},{b1_,b2_,b3_}]:={mul[a2,b3]-mul[a3,b2],mul[a3,b1]-mul[a1,b3],mul[a1,b2]-mul[a2,b1]};
dot[{a1_,a2_,a3_},{b1_,b2_,b3_}]:=mul[a1,b1]+mul[a2,b2]+mul[a3,b3];
geo[m_,z_,e_]:=Module[{X=pad[fX[m]],Y=pad[fY[m]],Z=pad[Prepend[z,0.]],rw,rww,rm},
  rw=der/@{X,Y,Z}; rww=der/@rw; rm={pad[fXm[m]],pad[fYm[m]],pad[Prepend[e,0.]]};
  dot[rw,cross[rww,cross[rw,rm]]]];
rhs[m_?NumericQ,z_?(VectorQ[#,NumericQ]&)]:=Module[{e=ConstantArray[0.,KK],g0,g1},
  Do[e[[k]]=0.; g0=geo[m,z,e][[k+2]]; e[[k]]=1.; g1=geo[m,z,e][[k+2]]; e[[k]]=-g0/(g1-g0),{k,KK}]; e];
(* integrate the scaled coefficients u_k = z_k R^k (R = 2.5) so that all components are O(1) *)
R=2.5; sc=R^Range[KK];
rhsU[m_?NumericQ,u_?(VectorQ[#,NumericQ]&)]:=sc rhs[m,u/sc];
run[init_,{m1_,m2_}]:=Module[{u=NDSolveValue[{y'[m]==rhsU[m,y[m]],y[1/2]==init sc},y,{m,m1,m2},MaxSteps->10^6,
   Method->"StiffnessSwitching",PrecisionGoal->10,AccuracyGoal->12]},Function[mm,u[mm]/sc]];
ms={0.2,0.3,0.4,0.6,0.7,0.8,0.9};
Do[
  init=Join[{Exp[-1/2]},Table[If[OddQ[k],c^k,0.],{k,2,KK}]];
  sL=run[init,{0.15,0.5}]; sR=run[init,{0.5,0.95}];
  val[mm_]:=If[mm<=0.5,sL[mm],sR[mm]];
  Print["--- normalisation z_k(1/2) = ",c,"^k (odd k >= 3); check z1 - Exp[-1/(4m)] at 0.2, 0.9: ",
    {val[0.2][[1]]-Exp[-1/0.8],val[0.9][[1]]-Exp[-1/3.6]}];
  Print["|z_k|^(1/k) for k = ",Range[3,KK,4]];
  Do[Print["m=",mm,": ",NumberForm[Table[Abs[val[mm][[k]]]^(1/k),{k,3,KK,4}],3]],{mm,ms}];
  Print["partial sums at (w,m) = (1,0.8), (1.2,0.9), (1.5,0.4), K = 9,13,...: "];
  Do[Print[p,": ",NumberForm[Table[Sum[val[p[[2]]][[k]] p[[1]]^k,{k,1,K2}],{K2,9,KK,4}],6]],{p,{{1.,0.8},{1.2,0.9},{1.5,0.4}}}],
 {c,{0.,0.3}}];
