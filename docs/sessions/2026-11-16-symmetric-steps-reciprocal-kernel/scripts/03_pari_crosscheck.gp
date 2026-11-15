\\ Run: gp -q 03_pari_crosscheck.gp — independent check of the groups for deg Q <= 10 (c <= 6), see ../README.md
rep(s) = sum(i = 0, s - 1, x^i);
Q(S) = my(c = vecmax(S)); sum(j = 1, #S, x^(c - S[j]) * rep(S[j])^2);
{
for (c = 2, 6,
  forsubset (c - 1, sub,
    S = concat(Vec(sub), [c]);
    if (gcd(S) == 1,
      q = Q(S); m = c - 1;
      if (polisirreducible(q),
        g = polgalois(q);
        print(S, "  |G| = ", g[1], "  |W_m| = ", 2^m * m!, "  index ", 2^m * m! / g[1], "  ", g[4]),
        print(S, "  reducible, factor degrees ", apply(poldegree, factor(q)[, 1]~))))));
}
quit
