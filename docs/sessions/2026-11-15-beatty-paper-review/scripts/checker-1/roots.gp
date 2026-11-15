default(realprecision, 60);
{
bad=0;
for(p=2,16, for(q=1,p-1,
  al=p/q;
  P=(2*t-1)^q - t^(p+q);
  r=polroots(P);
  ins=select(z->abs(z)<1-1e-20, r);
  rho0=solve(x=0.5,1-1e-9/ (p+q)^3, x^(1+al)-2*x+1);
  \\ guard: make sure solve bracket is valid (f(1/2)>0, f(just below 1)<0)
  mx=vecmax(apply(abs,ins));
  nmx=#select(z->abs(abs(z)-rho0)<1e-25, ins);
  onc=#select(z->abs(abs(z)-1)<1e-20, r);
  if(#ins!=q || abs(mx-rho0)>1e-25 || nmx!=1 || onc!=gcd(p,q)*0+ (onc), bad++; print("FAIL ",p," ",q," ",#ins," ",mx," ",rho0));
  if((p==3&&q==2)||(p==5&&q==2)||(p==6&&q==3), print(p,"/",q,": inside=",#ins," max|t|=",precision(mx,19)," rho0=",precision(rho0,19)," on circle=",onc));
));
print("q-roots failures: ",bad);
}
