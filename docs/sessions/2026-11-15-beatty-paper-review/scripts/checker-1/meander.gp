default(realprecision, 50);
Cprod(p,q)={my(r=polroots((y^(p+q)-2*y^q+1)/(y-1))); real(prod(j=1,#r, if(abs(r[j])<1,1-r[j],1)))};
\\ meander counts for steps +p,-q from 0, never negative; exact probabilities via DP on rationals->floats
mean(p,q,L)={my(v=Map(), w, tot); mapput(v,0,1.);
  for(l=1,L, w=Map(); my(K=Vec(v)); for(i=1,#K, my(h=K[i], c=mapget(v,h));
     mapput(w,h+p, if(mapisdefined(w,h+p), mapget(w,h+p),0)+c/2);
     if(h-q>=0, mapput(w,h-q, if(mapisdefined(w,h-q), mapget(w,h-q),0)+c/2))); v=w);
  my(K=Vec(v)); sum(i=1,#K, mapget(v,K[i]))};
\\ exact meander numbers m_l for series check of BF formula at z
mcount(p,q,L)={my(v=Map(), w, res=vector(L+1)); mapput(v,0,1); res[1]=1;
  for(l=1,L, w=Map(); my(K=Vec(v)); for(i=1,#K, my(h=K[i], c=mapget(v,h));
     mapput(w,h+p, if(mapisdefined(w,h+p), mapget(w,h+p),0)+c);
     if(h-q>=0, mapput(w,h-q, if(mapisdefined(w,h-q), mapget(w,h-q),0)+c))); v=w;
     my(K2=Vec(v)); res[l+1]=sum(i=1,#K2, mapget(v,K2[i])));
  res};
{
L=[[2,1],[3,1],[3,2],[5,2],[5,3],[7,3],[4,3],[7,4]];
for(i=1,#L, p=L[i][1]; q=L[i][2];
  print(p,"/",q,": closed form ",precision(Cprod(p,q),15),"  meander prob after 600 steps ",precision(mean(p,q,600),15)));
\\ BF product formula at z=0.3 and z=0.45, slopes 3/2 and 5/2
for(i=3,4, p=L[i][1]; q=L[i][2]; m=mcount(p,q,400);
  foreach([0.3,0.42], z,
    lhs=sum(l=0,400, m[l+1]*z^l);
    r=polroots(z*u^(p+q)-u^q+z); ins=select(t->abs(t)<1, r);
    rhs=real(prod(j=1,#ins,1-ins[j]))/(1-2*z);
    print(p,"/",q," z=",z," #small=",#ins," series ",precision(lhs,15)," product ",precision(rhs,15))));
\\ collapse (a): non-reduced (kd,d)
foreach([[2,2],[2,3],[3,2],[2,5],[4,3]], kd, k=kd[1]; d=kd[2];
  P=(2*t-1)^d-t^((k+1)*d); r=select(z->abs(z)<1-1e-20, polroots(P));
  \\ boundary system sum_i c_i A_j^{(i)}/t_i = 1, A_j=((2t-1)/t^(k+1))^j
  M=matrix(d,d,j,i, ((2*r[i]-1)/r[i]^(k+1))^(j-1)/r[i]);
  c=matsolve(M, vectorv(d,j,1));
  ro=sum(i=1,d, c[i]*((2*r[i]-1)/r[i]^(k+1))*r[i]^k);
  rhok=solve(x=0.5,0.99,x^(k+1)-2*x+1);
  nz=#select(x->abs(x)>1e-30, Vec(c));
  print("collapse(a) k=",k," d=",d," #roots=",#r," det!=0:",abs(matdet(M))>1e-30," nonzero c: ",nz," readout-(1-rho_k)=",precision(abs((1-ro)/2-(1-rhok)),5)));
\\ collapse (b)
foreach([[3,2,2],[3,2,3],[5,3,2],[5,2,2]], v, p=v[1]; q=v[2]; d=v[3];
  r=select(z->abs(z)<1-1e-20, polroots(y^(d*(p+q))-2*y^(d*q)+1));
  print("collapse(b) ",d*p,"/",d*q," #inside=",#r," (dq=",d*q,") prod-C=",precision(abs(prod(j=1,#r,1-r[j])-Cprod(p,q)),5)));
quit
}
