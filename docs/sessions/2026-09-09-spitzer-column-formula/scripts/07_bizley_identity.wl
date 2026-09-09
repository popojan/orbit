(* 07_bizley_identity.wl  (session 2026-09-09-spitzer-column-formula)

   Literature identification: the jump-ratio series
     sigma/sigma^-(p/q) = Exp[ Sum_{j>=1} Binomial[j(p+q), jp]/(j(p+q)) t^j ]  at  t = 2^-(p+q)
   is Bizley's generating function (Bizley 1954, J. Inst. Actuaries 80; Banderier-Wallner 2019, Thm 2.1):
     Sum_k Phi_k t^k = Exp[ Sum_j F_j t^j ],   F_j = Binomial[j(p+q), jp]/(j(p+q)),
   with Phi_k = #monotone paths (0,0) -> (kq, kp) staying weakly below y = (p/q) x.
   Bizley's own example m=3, n=2 gives F_1 = 2, F_2 = 21, F_3 = 1001/3 = our terms for slope 3/2.
   Probabilistic reading: sigma/sigma^- = 1/(1 - theta) = expected number of lattice contacts with the
   line (counting the start) of a weakly surviving walk; the paper's ballot term is Phi_1 2^-(p+q).
   Checks: (i) formal GF identity for 3/2 to t^8; (ii) truncated Bizley sums vs the exp-series.
*)
phi[p_, q_, k_] := Module[{f},
  f[x_, y_] := f[x, y] = Which[q y > p x, 0, x == 0 && y == 0, 1, True,
     If[x > 0, f[x - 1, y], 0] + If[y > 0, f[x, y - 1], 0]];
  f[k q, k p]];
Do[
  With[{p = Numerator[r], q = Denominator[r]},
    Module[{phis, bizley, series},
      phis = Table[phi[p, q, k], {k, 0, 12}];
      bizley = N[Sum[phis[[k + 1]] 2^(-k (p + q)), {k, 0, 12}], 20];
      series = N[Exp[Sum[Binomial[j (p + q), j p]/(j (p + q)) 2^(-j (p + q)), {j, 1, 400}]], 20];
      Print["p/q=", r, "  phi_k = ", phis[[;; 6]], "   Bizley sum(k<=12) = ", bizley, "   exp-series = ", series]]],
  {r, {2, 3, 3/2, 5/3}}];
(* GF identity check as formal power series: Sum phi_k t^k == Exp[Sum C(j(p+q),jp)/(j(p+q)) t^j] *)
p = 3; q = 2;
lhs = Sum[phi[p, q, k] t^k, {k, 0, 8}];
rhs = Series[Exp[Sum[Binomial[j (p + q), j p]/(j (p + q)) t^j, {j, 1, 8}]], {t, 0, 8}] // Normal;
Print["formal GF identity (3/2, to t^8): ", Expand[lhs - rhs] === 0];
