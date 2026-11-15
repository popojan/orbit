{
\\ deviation of coefficient j=2 for q<p<2q : sum_{i} (-1)^(i-1) e_{q-i} delta_{q+i}
for(q=2,40, for(p=q+1,2*q-1, if(gcd(p,q)!=1,next);
  dv=sum(i=max(1,p-q),q, (-1)^(i-1)*binomial(p+q,q-i)*(-2)*binomial(q,p-i));
  if(dv==0, print("zero deviation at j=2: ",p,"/",q))));
print("scan done"); quit
}
