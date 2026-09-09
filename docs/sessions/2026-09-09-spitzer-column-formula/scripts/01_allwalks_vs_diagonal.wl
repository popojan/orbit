(* 01_allwalks_vs_diagonal.wl  (session 2026-09-09-spitzer-column-formula)

   Question: why is C(alpha) defined through paths (1,0) -> (n,n) and not through
   all N-step walks under the barrier (meanders)?  Compare three normalizations of
   the same barrier problem  y <= Floor[alpha x]:

   (A) diagonal:  a(n) = #paths (1,0)->(n,n) under barrier;   a(n) Sqrt[Pi n]/4^n -> C
   (B) all N-step walks from (1,0) under barrier;             m1(N)/2^N          -> 2C = sigma
   (C) all N-step walks from (0,0) under barrier (first step forced R);  m0(N)/2^N -> C

   Expectation (written before the run): (B),(C) converge exponentially fast (the
   survival event is decided in a finite prefix, drift alpha-1 > 0), (A) only at
   rate O(1/n) (bridge correction, cf. paper's Prefix-comparison lemma).
   For alpha = 1 the meanders from (0,0) are Binomial[N, Floor[N/2]] (Dyck prefixes).
*)
$RecursionLimit = 10^6;
bar[alpha_, x_] := Floor[alpha x];

(* DP over (x,y) states for walks from start, N steps, weakly below barrier *)
meanders[alpha_, start_, N_] := Module[{states, new, x, y},
  states = <|start -> 1|>;
  Do[
    new = <||>;
    KeyValueMap[Function[{pt, cnt},
      {x, y} = pt;
      If[y <= bar[alpha, x + 1], new[{x + 1, y}] = Lookup[new, Key[{x + 1, y}], 0] + cnt];
      If[y + 1 <= bar[alpha, x], new[{x, y + 1}] = Lookup[new, Key[{x, y + 1}], 0] + cnt];
    ], states];
    states = new;
  , {N}];
  Total[Values[states]]
];

(* diagonal count (1,0)->(n,n) via memoized DP *)
diag[alpha_, n_] := Module[{f},
  f[x_, y_] := f[x, y] = Which[
    y > bar[alpha, x], 0,
    x == 1 && y == 0, 1,
    True, (If[x > 1, f[x - 1, y], 0]) + (If[y > 0, f[x, y - 1], 0])];
  f[n, n]];

Print["slope 2: C(2) = 1/phi^2 = ", N[1/GoldenRatio^2, 10]];
Do[Print["  N=", nn, "  from(1,0)/2^N = ", N[meanders[2, {1, 0}, nn]/2^nn, 8],
   "   from(0,0)/2^N = ", N[meanders[2, {0, 0}, nn]/2^nn, 8]], {nn, {20, 40, 80, 160}}];
Do[Print["  n=", nn, "  diagonal a(n) Sqrt[Pi n]/4^n = ", N[diag[2, nn] Sqrt[Pi nn]/4^nn, 8]], {nn, {50, 100, 200, 400}}];

Print["slope 3/2 (paper: C(3/2) = 0.2518...):"];
Do[Print["  N=", nn, "  from(1,0)/2^N = ", N[meanders[3/2, {1, 0}, nn]/2^nn, 8],
   "   from(0,0)/2^N = ", N[meanders[3/2, {0, 0}, nn]/2^nn, 8]], {nn, {40, 80, 160, 320}}];
Do[Print["  n=", nn, "  diagonal a(n) Sqrt[Pi n]/4^n = ", N[diag[3/2, nn] Sqrt[Pi nn]/4^nn, 8]], {nn, {100, 200, 400}}];

Print["slope 1 (Catalan): meanders from (0,0) = Binomial[N, Floor[N/2]] ?"];
Do[Print["  N=", nn, "  m0(N) = ", meanders[1, {0, 0}, nn], "  Binomial[N,Floor[N/2]] = ", Binomial[nn, Floor[nn/2]]], {nn, {10, 11, 20, 21}}];
