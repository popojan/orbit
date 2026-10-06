X[n_,m_]:=(n^(2m)-n)/(n-1); Y[n_,m_]:=Sqrt[(n^2-n^(2m))(n^(2m)-1)]/(n-1);
e[n_,m_]=D[X[n,m],n]^2+D[Y[n,m],n]^2;
f[n_,m_]=D[X[n,m],n]D[X[n,m],m]+D[Y[n,m],n]D[Y[n,m],m];
P[n_,m_]=(2D[f[n,m],n]-D[e[n,m],m])/f[n,m];
h[n_,m_]=e[n,m]+(D[e[n,m],m]P[n,m]-D[e[n,m],n,m])/D[P[n,m],m];
Print["h(n,m) table (rows n=2,5,20; cols m=0.2,0.35,0.6,0.8):"];
Print[TableForm[Table[N[h[n,m],12],{n,{2,5,20}},{m,{1/5,7/20,3/5,4/5}}]]];
Print["f sign table (same grid): ", Table[Sign[N[f[n,m]]],{n,{2,5,20}},{m,{1/5,7/20,3/5,4/5}}]];
