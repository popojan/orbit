\\ quadunit / quadregulator timings for primes = 3 mod 4 near 10^e; prints D, digits of x1, x1 mod 1e9+7, ms
default(parisizemax, 2^31);
{
for(e = 4, 12, D = nextprime(10^e); while(D % 4 != 3, D = nextprime(D + 1));
  t0 = getabstime(); xd = -1; xm = -1; t1 = t0;
  if(e <= 10, u = quadunit(4*D); if(norm(u) == -1, u = u^2); t1 = getabstime(); x = real(u); xd = #digits(x); xm = x % (10^9+7));
  t2 = getabstime(); R = quadregulator(4*D); t3 = getabstime();
  printf("%d %d %d quadunit %d ms quadregulator %d ms R %.6g\n", D, xd, xm, t1 - t0, t3 - t2, R));
}
