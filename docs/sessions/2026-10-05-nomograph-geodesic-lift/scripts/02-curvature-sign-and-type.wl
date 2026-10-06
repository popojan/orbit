(* Sign of kappa (orientation: increasing n), Jacobian sign, inflection scan, and the type
   of Z_m = A Z_s - B kappa (1+Z_s^2)/Z_ss : dZ_m/dZ_ss has the sign of B*kappa *)
X[n_,m_]:=(n^(2m)-n)/(n-1); Y[n_,m_]:=Sqrt[(n^2-n^(2m))(n^(2m)-1)]/(n-1);
kn[n_,m_]=D[X[n,m],n]D[Y[n,m],{n,2}]-D[Y[n,m],n]D[X[n,m],{n,2}];
J[n_,m_]=D[X[n,m],n]D[Y[n,m],m]-D[Y[n,m],n]D[X[n,m],m];
ns={1.01,1.1,1.5,2,5,20,100,1000,10^5}; ms={0.05,0.15,0.3,0.45,0.55,0.7,0.85,0.95};
Print["m = ",ms];
Print["sign kappa:\n",TableForm[Table[Sign[N[kn[n,m],30]],{n,ns},{m,ms}],TableHeadings->{ns,None}]];
Print["sign J = sign(B):\n",TableForm[Table[Sign[N[J[n,m],30]],{n,ns},{m,ms}],TableHeadings->{ns,None}]];
Do[sg=Table[Sign[N[kn[n,m],30]],{n,Join[Table[1+10^-k,{k,4,1,-1}],Range[2,50,1/2],10^Range[2,12]]}];
  Print["m=",m,": sign changes of kappa along C_m: ",Count[Differences[sg],x_/;x!=0]],
 {m,{1/20,1/10,1/5,3/10,2/5,9/20,11/20,3/5,7/10,4/5,9/10,19/20}}];
(* start on the unit circle: tangent is radial *)
Xt[t_,m_]:=(Exp[2m t]-Exp[t])/(Exp[t]-1);
Yt[t_,m_]:=t Sqrt[Normal@Series[(Exp[2t]-Exp[2m t])(Exp[2m t]-1)/t^2,{t,0,4}]]/(Exp[t]-1);
p0=Simplify[{Limit[Xt[t,m],t->0],Limit[Yt[t,m],t->0]},0<m<1];
tg=Simplify[{Limit[D[Xt[t,m],t],t->0],Limit[D[Yt[t,m],t],t->0]},0<m<1];
Print["start ",p0,"  tangent ",tg,"  tangent - m*start = ",Simplify[tg-m p0,0<m<1]];
