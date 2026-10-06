Xf[n_,m_]:=(n^(2m)-n)/(n-1); Yf[n_,m_]:=Sqrt[(n^2-n^(2m))(n^(2m)-1)]/(n-1);
res[Zexpr_]:=Module[{X=Xf[n,m],Y=Yf[n,m],Z,zx,zy,Jm},
  Z=Zexpr/.{x->X,y->Y};
  zx=D[Zexpr,x]/.{x->X,y->Y}; zy=D[Zexpr,y]/.{x->X,y->Y};
  Det[{{D[X,n],D[Y,n],D[Z,n]},{D[X,{n,2}],D[Y,{n,2}],D[Z,{n,2}]},{-zx,-zy,1}}]];
Do[Print[c[[1]],": ",N[res[c[[2]]]/.n->3/.{{m->1/5},{m->7/20},{m->7/10}},6]],
 {c,{{"Z=0 (plane, curvature only)",0},{"Z=x^2+y^2",x^2+y^2},{"Z=log r",Log[x^2+y^2]/2},{"Z=n",(x^2+x+y^2)/(x+1)},{"Z=log n",Log[(x^2+x+y^2)/(x+1)]},{"Z=y^2",y^2},{"Z=x y",x y}}}];
