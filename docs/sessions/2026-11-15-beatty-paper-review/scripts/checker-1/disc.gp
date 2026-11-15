{
bad=0; cnt=0;
for(s=3,60, for(q=1,(s-1)\2, p=s-q; if(gcd(p,q)!=1, next);
  cnt++;
  N=(y^(p+q)-2*y^q+1)/(y-1);
  d=poldisc(N);
  f=(-1)^binomial(p+q,2)*((p+q)^(p+q)-2^(p+q)*p^p*q^q)/(p-q)^2;
  if(d!=f, bad++; print("disc formula FAIL ",p," ",q));
  if(s%2==1, if(d%2==0, bad++; print("parity FAIL ",p," ",q)),
     h=(p+q)/2; dd=(p-q)/2; u=(p^p*q^q-h^(2*h))/dd^2;
     if(denominator(u)!=1 || u%2==0 || u<h^(2*h-1) || abs(d)!=2^(p+q-2)*u || sign(d)!=(-1)^(h-1), bad++; print("even case FAIL ",p," ",q," ",u)));
  if(valuation(d,2)>p+q-2, bad++; print("v2 FAIL"));
));
print("disc: pairs ",cnt,", failures ",bad);
}
