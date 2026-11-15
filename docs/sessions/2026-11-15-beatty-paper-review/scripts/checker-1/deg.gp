default(realprecision, 400);
default(parisize, 400000000);
subpoly(p,q)={
  my(n=p+q-1, N=(y^(p+q)-2*y^q+1)/(y-1), r=polroots(N), P=1, v);
  forsubset([n,q], S, v=prod(i=1,q,1-r[S[i]]); P=P*(x-v));
  my(Q=round(real(P)), err=vecmax(abs(Vec(P-Q))));
  if(err>1e-50, print("ROUNDING PROBLEM ",p,"/",q," ",err));
  [Q, r];
}
{
L=[[2,1],[3,1],[4,1],[5,1],[6,1],[7,1],[3,2],[5,2],[7,2],[9,2],[11,2],[4,3],[5,3],[7,3],[8,3],[10,3],[5,4],[7,4],[9,4],[6,5],[7,5]];
for(i=1,#L, p=L[i][1]; q=L[i][2]; n=p+q-1;
  w=subpoly(p,q); Q=w[1]; r=w[2];
  fa=factor(Q); degs=vector(#fa~, j, poldegree(fa[j,1])*fa[j,2]);
  \\ C = product over roots inside unit disc
  C=prod(j=1,n, if(abs(r[j])<1, 1-r[j], 1));
  \\ which factor has C as root
  mc=0; for(j=1,#fa~, if(abs(subst(fa[j,1],x,real(C)))<1e-100, mc=fa[j,1]));
  dC=poldegree(mc); nrm=abs(polcoeff(mc,0));
  pal = (mc==polrecip(mc)) || (mc==-polrecip(mc));
  \\ rem:normfree prediction (p-q)^(q degC / n), cor:degree prediction
  pred=(p-q)^(q*dC/n);
  \\ rem:compound leading coefficients
  dg=poldegree(Q); B=binomial(p+q,q); lead=1; jmax=0;
  for(j=0,dg, if(q*j<p, jmax=j; if(polcoeff(Q,dg-j)!=(-1)^j*binomial(B,j), lead=0)));
  jd=ceil(p/q); dev=if(jd<=dg, polcoeff(Q,dg-jd)-(-1)^jd*binomial(B,jd), 0);
  tr=-polcoeff(mc,dC-1);
  print(p,"/",q," n=",n," binom=",binomial(n,q)," factor degs=",degs," degC=",dC," |N(C)|=",nrm,if(nrm==pred," =pred"," !=pred(",pred,")")," pal=",pal," C=",precision(real(C),12)," lead(j<=",jmax,")=",lead," firstdev=",dev," trC=",tr," tr all=",-polcoeff(Q,dg-1)," B=",B);
);
\\ slope 5/2 orbit norms
w=subpoly(5,2); fa=factor(w[1]); for(j=1,#fa~, print("5/2 factor deg ",poldegree(fa[j,1])," norm ",abs(polcoeff(fa[j,1],0))," trace ",-polcoeff(fa[j,1],poldegree(fa[j,1])-1)));
\\ 3/2 polynomial
print(subpoly(3,2)[1]);
\\ q=1 formula
for(k=2,7, Q=subpoly(k,1)[1]; F=(-1)^(k+1)*((1-x)^(k+1)+2*x-1)/x; if(Q!=F, print("q=1 FAIL ",k)));
print("q=1 closed form checked");
quit
}
