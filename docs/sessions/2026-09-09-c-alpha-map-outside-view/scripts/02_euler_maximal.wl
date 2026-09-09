(* 02_euler_maximal.wl — H2 (Euler product over rationals) and H7 (maximal-ergodic bound), reruns with fixes. *)
PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];

mu[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);

Print["=== H2: Euler product over rationals  2C(a) = Prod_{r>a} Phi_r(2^-(p+q))^-1 ==="];
lambdaRay[p_, q_, tol_] := Module[{sum = 0, m = 1, term},
  While[True,
    term = Binomial[m (p + q), m p]/(m (p + q) 2^(m (p + q)));
    sum += term; m++;
    If[term < tol, Break[]]];
  sum];
eulerSum[a_, qmax_, pmax_, tol_, includeEq_] := Sum[
  Sum[If[GCD[p, q] == 1 && (p/q > a || (includeEq && p/q == a)), lambdaRay[p, q, tol], 0],
    {p, Floor[a q], pmax}],
  {q, 1, qmax}];
Do[
  Module[{a = pair[[1]], qmax = pair[[2]], lam, lamm, es, esm, tail},
    lam = -Log[2 BeattyBarrierConstant[a, WorkingPrecision -> 30]];
    lamm = -Log[2 BeattyBarrierConstant[a, WorkingPrecision -> 30, "Barrier" -> "Strict"]];
    es = eulerSum[a, qmax, 260, 10^-40, False];
    esm = eulerSum[a, qmax, 260, 10^-40, True];
    tail = N[mu[a]^(qmax + 1)/((qmax + 1) (1 - mu[a])), 3];
    Print[a, "  Q=", qmax, "  Lambda=", N[lam, 18], "  raySum(a,inf)=", N[es, 18], "  diff=", N[lam - es, 3],
      "  tailBound=", tail];
    Print["     Lambda^-=", N[lamm, 18], "  raySum[a,inf)=", N[esm, 18], "  diff=", N[lamm - esm, 3]];
    Print["     2C=", N[2 BeattyBarrierConstant[a, WorkingPrecision -> 30], 18], "  product=", N[Exp[-es], 18]]],
  {pair, {{3, 60}, {5/2, 100}, {2, 140}}}];

Print[""];
Print["--- integer factors of the product: Phi_k(2^-(k+1)) = 2 rho_k = 2/tau_k ---"];
Do[Print[k, "  Phi=", N[BizleyGeneratingFunction[k, 2^-(k + 1), WorkingPrecision -> 20], 15], "  2/tau_k=",
   N[2 (rho /. FindRoot[rho^(k + 1) == 2 rho - 1, {rho, 0.5000001, 0.9999999}, WorkingPrecision -> 30]), 15]],
  {k, 2, 6}];

Print[""];
Print["=== H7: maximal-ergodic bound 1/a vs smooth band rho0^a vs actual rho = 1 - 2C  (bracket fixed) ==="];
rho0[a_] := rho /. FindRoot[rho^(a + 1) == 2 rho - 1, {rho, 0.5000001, 0.9999999}, WorkingPrecision -> 30];
Do[
  With[{rr = rho0[a], act = 1 - 2 BeattyBarrierConstant[a, WorkingPrecision -> 20]},
    Print[N[a, 5], "  1/a=", N[1/a, 8], "  rho0^a=", N[rr^a, 8], "  rho0^(a+1)=", N[rr^(a + 1), 8],
      "  actual=", N[act, 8], "  ratio (rho0^a)/(1/a)=", N[a rr^a, 6]]],
  {a, {11/10, 5/4, 3/2, 2, 3, 5, Sqrt[2], Pi, 8}}];
Print["max over a in (1,20] of a*rho0^a : ",
  NMaximize[{a rho0[a], 1.0001 <= a <= 20}, a, WorkingPrecision -> 20][[1]]];
