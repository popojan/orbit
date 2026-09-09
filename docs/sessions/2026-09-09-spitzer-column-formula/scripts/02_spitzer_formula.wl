(* 02_spitzer_formula.wl  (session 2026-09-09-spitzer-column-formula)

   Column representation of the fair-coin walk: G_x = #up-steps in column x are
   i.i.d. Geometric, P(G = g) = 2^-(g+1).  S_n = G_1 + ... + G_n is negative binomial,
     P(S_n = k) = Binomial[n+k-1, k] 2^-(n+k),   P(S_n <= m) = BetaRegularized[1/2, n, m+1].
   Survival at slope alpha  <=>  S_n <= Floor[alpha n] for all n >= 1   (alpha* = sup S_n/n).

   Sparre Andersen / Spitzer (Feller II, XII.7) for i.i.d. steps G_n - alpha with drift 1-alpha < 0:
     sigma(alpha)  = P(sup_n (S_n - alpha n) <= 0) = Exp[- Sum_{n>=1} P(S_n >  alpha n)/n]   (weak barrier, = 2C)
     sigma^-(alpha)= P(sup_n (S_n - alpha n) <  0) = Exp[- Sum_{n>=1} P(S_n >= alpha n)/n]   (strict barrier, = 2C^-)
     J = (sigma - sigma^-)/2,   sigma/sigma^- = Exp[ Sum_{m>=1} P(S_{mq} = mp)/(mq) ]  for alpha = p/q.

   Pre-registered predictions (written before the run):
     H1: series reproduces C(2) = 1/phi^2 and C(3) = root of x^3-4x^2+6x-2 to full precision.
     H2: C(3/2), C(5/2) agree with DP / survey values 0.2518, 0.4124.
     H3: J(3/2) agrees with the paper's 0.0272922840.
     H4: the ratio series equals the direct sigma/sigma^- quotient.
   Truncation error of the series ~ mu(alpha)^nmax, mu = (a+1)^(a+1)/(2^(a+1) a^a).
*)
wp = 40;
cdf[n_, m_] := If[m < 0, 0, BetaRegularized[1/2, n, m + 1]];
tailGT[n_, alpha_] := 1 - cdf[n, Floor[alpha n]];
tailGE[n_, alpha_] := 1 - cdf[n, Ceiling[alpha n] - 1];
sigma[alpha_, nmax_] := Exp[-Sum[N[tailGT[n, alpha], wp]/n, {n, 1, nmax}]];
sigmaMinus[alpha_, nmax_] := Exp[-Sum[N[tailGE[n, alpha], wp]/n, {n, 1, nmax}]];
pmf[n_, k_] := Binomial[n + k - 1, k]/2^(n + k);

C2 = 1/GoldenRatio^2;
C3 = x /. First@NSolve[x^3 - 4 x^2 + 6 x - 2 == 0 && 0 < x < 1, x, WorkingPrecision -> 30];
Print["alpha=2:   Spitzer C = ", N[sigma[2, 600]/2, 15], "   exact 1/phi^2 = ", N[C2, 15]];
Print["alpha=3:   Spitzer C = ", N[sigma[3, 400]/2, 15], "   exact root    = ", N[C3, 15]];
Print["alpha=3/2: Spitzer C = ", N[sigma[3/2, 3000]/2, 12], "   (DP N=320: 0.25185)"];
Print["alpha=5/2: Spitzer C = ", N[sigma[5/2, 800]/2, 12], "   (survey 0.4124)"];
Print["alpha=Sqrt[2]: C = ", N[sigma[Sqrt[2], 4000]/2, 12]];
Print["alpha=Sqrt[3]: C = ", N[sigma[Sqrt[3], 1000]/2, 12]];
Print["alpha=GoldenRatio: C = ", N[sigma[GoldenRatio, 2000]/2, 12]];
Print["alpha=Pi: C = ", N[sigma[Pi, 400]/2, 12]];

J2 = (sigma[2, 600] - sigmaMinus[2, 600])/2;
Print["J(2) = ", N[J2, 12], "   (7-3Sqrt[5])/4 = ", N[(7 - 3 Sqrt[5])/4, 12]];
J32 = (sigma[3/2, 3000] - sigmaMinus[3/2, 3000])/2;
Print["J(3/2) = ", N[J32, 12], "   (paper: 0.0272922840)"];

ratio[p_, q_, mmax_] := Exp[Sum[N[pmf[m q, m p], wp]/(m q), {m, 1, mmax}]];
Print["sigma/sigma^- at 2: direct ", N[sigma[2, 600]/sigmaMinus[2, 600], 15], "  series ", N[ratio[2, 1, 300], 15]];
Print["sigma/sigma^- at 3/2: direct ", N[sigma[3/2, 3000]/sigmaMinus[3/2, 3000], 12], "  series ", N[ratio[3, 2, 1000], 12]];
Print["ballot m=1 term at 3/2: ", N[pmf[2, 3]/2, 12], "  full log ratio ", N[Log[ratio[3, 2, 1000]], 12]];
Print["ballot m=1 term at 2: ", N[pmf[1, 2]/1, 12], "  full log ratio ", N[Log[ratio[2, 1, 300]], 12]];
