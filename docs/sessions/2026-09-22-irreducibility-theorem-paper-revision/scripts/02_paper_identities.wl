(* 02_paper_identities.wl  --  numerical re-checks of the identities written into the paper today.

   (a) Reflection identity (2026-09-09 H1), from the negative-binomial column law
       P(S_n = k) = Binomial[n+k-1, k] 2^-(n+k):
         C(alpha)  = exp(-Sum_n P(S_n <  n/alpha)/n),
         C^-(alpha) = exp(-Sum_n P(S_n <= n/alpha)/n),
       against the paclet (Method -> "Series", both barriers).
   (b) Floor-free Sparre Andersen series = smooth envelope (2026-09-09 evening, section 12):
         1/2 exp(-Sum_n (1 - I_{1/2}(n, alpha n + 1))/n) = 1 - rho0(alpha)         = U,
         1/2 exp(-Sum_n (1 - I_{1/2}(n, alpha n))/n)     = (1 - rho0(alpha)^alpha)/2 = L,
       rho0^(alpha+1) = 2 rho0 - 1.
   Everything at 30 digits with the truncation tail bounded by mu^N/(N(1-mu)). *)

<< Orbit`

prec = 40; NT = 3000;

pLess[n_, x_] := N[Sum[Binomial[n + k - 1, k] 2^-(n + k), {k, 0, Ceiling[x] - 1}], prec];
(* P(S_n <= K) = I_{1/2}(n, K+1); P(S_n < x) = P(S_n <= ceil(x)-1) = I_{1/2}(n, ceil(x)) *)
pLessB[n_, x_] := BetaRegularized[1/2, n, Ceiling[x]];
pLeqB[n_, x_] := BetaRegularized[1/2, n, Floor[x] + 1];

Print["(a) reflection identity: C = exp(-Sum P(S_n < n/alpha)/n), C^- with <="];
Print["    sanity of the incomplete-beta form of the column law (n = 7, x = 4.3): ",
  pLess[7, 4.3] - N[pLessB[7, 4.3], prec]];
Do[Module[{a = N[al, prec + 10], cRef, cmRef, c, cm},
   cRef = BeattyBarrierConstant[al, Method -> "Series", WorkingPrecision -> prec];
   cmRef = BeattyBarrierConstant[al, Method -> "Series", WorkingPrecision -> prec, "Barrier" -> "Strict"];
   (* Floor/Ceiling on the EXACT slope: n/al is an exact integer at the boundary columns *)
   c = Exp[-Sum[N[pLessB[n, n/al], prec + 10]/n, {n, 1, NT}]];
   cm = Exp[-Sum[N[pLeqB[n, n/al], prec + 10]/n, {n, 1, NT}]];
   Print["    alpha = ", al, ":  |C - reflected| = ", ScientificForm[Abs[c - cRef], 3],
    "   |C^- - reflected| = ", ScientificForm[Abs[cm - cmRef], 3]]],
  {al, {3/2, 2, 5/2, 5/3, GoldenRatio, Sqrt[2], Pi}}];
Print[""];

Print["(b) floor-free series = smooth envelope"];
rho0[a_] := rho /. FindRoot[rho^(a + 1) - 2 rho + 1 == 0, {rho, 0.7, 0.51, 0.999}, WorkingPrecision -> prec];
Do[Module[{a = N[al, prec + 10], r0, u, l, su, sl},
   r0 = rho0[a]; u = 1 - r0; l = (1 - r0^a)/2;
   su = 1/2 Exp[-Sum[(1 - BetaRegularized[1/2, n, a n + 1])/n, {n, 1, NT}]];
   sl = 1/2 Exp[-Sum[(1 - BetaRegularized[1/2, n, a n])/n, {n, 1, NT}]];
   Print["    alpha = ", al, ":  |series_U - U| = ", ScientificForm[Abs[su - u], 3],
    "   |series_L - L| = ", ScientificForm[Abs[sl - l], 3]]],
  {al, {3/2, 5/2, 8/5, GoldenRatio, 2, 3}}];
Print[""];
Print["(d) small-root factor ends: N_-(1) = C, N_-(0) = -C/(2 C^-), N_+(1) = (p-q)/C"];
kerN[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];
Do[Module[{p = Numerator[al], q = Denominator[al], roots, small, large, nm, cRef, cmRef},
   roots = y /. NSolve[kerN[p, q] == 0, y, WorkingPrecision -> prec + 10];
   small = Select[roots, Abs[#] < 1 &]; large = Select[roots, Abs[#] > 1 &];
   cRef = BeattyBarrierConstant[al, Method -> "Series", WorkingPrecision -> prec];
   cmRef = BeattyBarrierConstant[al, Method -> "Series", WorkingPrecision -> prec, "Barrier" -> "Strict"];
   nm = Times @@ (-small);   (* N_-(0) = prod (0 - y_i) *)
   Print["    ", al, ": q = ", q, ", #small = ", Length[small],
    "  |N_-(1) - C| = ", ScientificForm[Abs[Times @@ (1 - small) - cRef], 3],
    "  |N_-(0) + C/(2C^-)| = ", ScientificForm[Abs[nm + cRef/(2 cmRef)], 3],
    "  |N_+(1) - (p-q)/C| = ", ScientificForm[Abs[Times @@ (1 - large) - (p - q)/cRef], 3]]],
  {al, {3/2, 5/2, 4/3, 7/3, 7/4, 8/5, 3}}];
Print[""];
Print["(c) Lundberg root check: theta* solves (1-theta)(1+theta)^alpha = 1, rho0 = 1/(1+theta*)"];
Do[Module[{a = N[al, prec], th, r0},
   th = t /. FindRoot[(1 - t) (1 + t)^a == 1, {t, 0.9, 0.001, 0.9999}, WorkingPrecision -> prec];
   r0 = rho0[a];
   Print["    alpha = ", al, ":  |1/(1+theta*) - rho0| = ", ScientificForm[Abs[1/(1 + th) - r0], 3],
    "   2L = theta*: ", ScientificForm[Abs[th - (1 - r0^a)], 3],
    "   2U = 2theta*/(1+theta*): ", ScientificForm[Abs[2 th/(1 + th) - 2 (1 - r0)], 3]]],
  {al, {3/2, GoldenRatio, 3}}];
