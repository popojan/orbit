(* 10_sparre_andersen_formal.wl  (session 2026-09-09-spitzer-column-formula)

   Formal power-series check of the Sparre Andersen identity as used in the paper, for the
   column walk X_n = S_n - alpha n (S_n = sum of n i.i.d. Geometric(1/2), P(G=g) = 2^-(g+1)):
     strict ladder epoch  tau+ = min{n>=1 : S_n >  alpha n}:  1 - Sum P(tau+=n) s^n = Exp[-Sum s^n/n P(S_n >  alpha n)]
     weak   ladder epoch  tau0 = min{n>=1 : S_n >= alpha n}:  1 - Sum P(tau0=n) s^n = Exp[-Sum s^n/n P(S_n >= alpha n)]
   Left side by exact dynamic programming over columns (rational arithmetic), right side from the
   exact negative-binomial tails; identity checked coefficient by coefficient to order ORD.
   Passing this check verifies the theorem's content for these walks (the citation is then only
   an attribution question).
*)
ORD = 40;
pG[g_] := If[g < 0, 0, 2^-(g + 1)];          (* P(G = g) *)
pGgt[g_] := If[g < 0, 1, 2^-(g + 1)];        (* P(G > g) *)
pGge[g_] := If[g <= 0, 1, 2^-g];             (* P(G >= g) *)
pSgt[n_, a_] := 1 - Sum[Binomial[n + k - 1, k] 2^-(n + k), {k, 0, Floor[a n]}];     (* P(S_n > a n) *)
pSge[n_, a_] := 1 - Sum[Binomial[n + k - 1, k] 2^-(n + k), {k, 0, Ceiling[a n] - 1}]; (* P(S_n >= a n) *)

(* DP: dist[s] = P(S_k = s, no ladder epoch up to k); cap[k] = largest allowed S_k *)
ladderDist[a_, ord_, capF_, pTail_] := Module[{dist = <|0 -> 1|>, new, tau = {}, cap, capPrev, s, pr},
  Do[
    cap = capF[n];
    (* probability that the ladder epoch is exactly n *)
    AppendTo[tau, Total[KeyValueMap[Function[{s0, p0}, p0 pTail[cap + 1 - s0]], dist]]];
    new = <||>;
    KeyValueMap[Function[{s0, p0},
      Do[new[s1] = Lookup[new, Key[s1], 0] + p0 pG[s1 - s0], {s1, s0, cap}]], dist];
    dist = new,
    {n, 1, ord}];
  tau];

Do[
  Module[{tauStrict, tauWeak, lhsS, rhsS, lhsW, rhsW},
    tauStrict = ladderDist[a, ORD, Floor[a #] &, pGge];        (* epoch n: S_n > floor(a n)  <=> G >= floor(a n)+1-s *)
    tauWeak   = ladderDist[a, ORD, Ceiling[a #] - 1 &, pGge];  (* epoch n: S_n >= ceil(a n)  <=> G >= ceil(a n)-s   *)
    lhsS = 1 - Sum[tauStrict[[n]] s^n, {n, 1, ORD}];
    rhsS = Normal[Series[Exp[-Sum[s^n/n pSgt[n, a], {n, 1, ORD}]], {s, 0, ORD}]];
    lhsW = 1 - Sum[tauWeak[[n]] s^n, {n, 1, ORD}];
    rhsW = Normal[Series[Exp[-Sum[s^n/n pSge[n, a], {n, 1, ORD}]], {s, 0, ORD}]];
    Print["alpha = ", a, ":  strict identity to order ", ORD, ": ", Expand[lhsS - rhsS] === 0,
      "   weak identity: ", Expand[lhsW - rhsW] === 0];
    Print["   P(tau+ = infinity) partial (1 - sum to ", ORD, ") = ", N[1 - Total[tauStrict], 10],
      "   vs sigma(alpha) from the series (600 terms) = ",
      N[Exp[-Sum[pSgt[n, a]/n, {n, 1, 600}]], 10]]],
  {a, {2, 3/2, 5/3}}];
