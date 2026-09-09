(* 03_jump_ratio_algebraic.wl  (session 2026-09-09-spitzer-column-formula)

   The jump ratio  sigma/sigma^-(p/q) = Exp[Lambda],
     Lambda = Sum_{m>=1} Binomial[m(p+q), mp]/(m(p+q)) 2^-m(p+q)
   is a root-of-unity filtered log of the generalized binomial series B_t(z),
     B_t(z) = 1 + z B_t(z)^t,   ln B_t(z) = Sum_{k>=1} Binomial[t k, k]/(t k) z^k   (GKP 5.58-5.61),
   with t = (p+q)/p, z = 2^-((p+q)/p), k = mp.  Hence Exp[Lambda] is algebraic.

   Integer slope k (q = 1): no filter, t = k+1, z = 2^-(k+1), so Exp[Lambda] = B_{k+1}(2^-(k+1)).
   Substituting B = 2u in B = 1 + z B^(k+1) gives u^(k+1) - 2u + 1 = 0, the ruin equation.

   Pre-registered predictions (written before the run):
     H5: sigma/sigma^-(k) = 2 rho_k with rho_k = 1/tau_k the ruin root in (0,1), k = 2..5.
     H6: hence J(k) = (1-rho_k)(2 rho_k - 1)/(2 rho_k);  J(2) = (7 - 3 Sqrt[5])/4.
     H7: sigma/sigma^-(3/2) is algebraic (degree not predicted; found by RootApproximant).
     H8: B_3(1/8) = Sqrt[5] - 1 (direct check of the generalized-binomial identification).
*)
wp = 60;
cdf[n_, m_] := If[m < 0, 0, BetaRegularized[1/2, n, m + 1]];
tailGT[n_, alpha_] := 1 - cdf[n, Floor[alpha n]];
tailGE[n_, alpha_] := 1 - cdf[n, Ceiling[alpha n] - 1];
sigma[alpha_, nmax_] := Exp[-Sum[N[tailGT[n, alpha], wp]/n, {n, 1, nmax}]];
sigmaMinus[alpha_, nmax_] := Exp[-Sum[N[tailGE[n, alpha], wp]/n, {n, 1, nmax}]];
pmf[n_, k_] := Binomial[n + k - 1, k]/2^(n + k);
ratio[p_, q_, mmax_] := Exp[Sum[N[pmf[m q, m p], wp]/(m q), {m, 1, mmax}]];

Do[
  rho = u /. First@NSolve[u^(k + 1) - 2 u + 1 == 0 && 0 < u < 1, u, WorkingPrecision -> wp];
  r = ratio[k, 1, 400];
  Print["k=", k, ": ratio series = ", N[r, 20], "   2 rho_k = ", N[2 rho, 20],
    "   J(k) direct = ", N[(sigma[k, 500] - sigmaMinus[k, 500])/2, 15],
    "   (1-rho)(2rho-1)/(2rho) = ", N[(1 - rho) (2 rho - 1)/(2 rho), 15]],
  {k, 2, 5}];

r32 = ratio[3, 2, 2000];
Print["ratio(3/2) = ", N[r32, 40]];
alg = RootApproximant[N[r32, 50], 6];
Print["RootApproximant deg<=6: ", alg];
Print["MinimalPolynomial: ", MinimalPolynomial[alg, x]];
Print["check root numerically: ", N[alg, 40]];

B = b /. First@Select[NSolve[b == 1 + b^3/8, b, WorkingPrecision -> 40], 0 < Re[b /. #] < 1.5 && Abs[Im[b /. #]] < 10^-20 &];
Print["B_3(1/8) = ", N[B, 20], "   Sqrt[5]-1 = ", N[Sqrt[5] - 1, 20]];
