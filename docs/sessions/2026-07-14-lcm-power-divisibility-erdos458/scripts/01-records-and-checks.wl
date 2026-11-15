(* 01-records-and-checks.wl
   Session 2026-07-14: LCM power divisibility (n-1)^k | lcm(1..n)
   Part 1: reformulation cross-check against direct LCM computation
   Part 2: primorial k_max table
   Part 3: record scans of K(m) = max k with m^k | lcm(1..m+1), restricted and not
   Part 4: the unshifted variant n^k | lcm(1..n)
   Run: wolframscript -file 01-records-and-checks.wl   (~5 min, dominated by Part 3) *)

(* -- Part 1: (n-1)^k | lcm(1..n)  <=>  q^(k e) <= n for all q^e || n-1 (Lemma 1) -- *)
cond[n_, k_] := AllTrue[FactorInteger[n - 1], #[[1]]^(k #[[2]]) <= n &];
pps = Select[Range[3, 5000], PrimePowerQ];
Do[
  direct = Select[pps, Divisible[LCM @@ Range@#, (# - 1)^k] &];
  refor = Select[pps, cond[#, k] &];
  Print["k=", k, "  reformulation matches direct LCM: ", direct === refor,
    "  (", Length@direct, " hits)"];
  , {k, 2, 3}];

(* -- Part 2: k_max(p#+1) = Floor[Log[p, p#+1]], largest prime always binding -- *)
Print["primorial k_max: ",
  Table[{p, Floor@Log[p, Times @@ Prime@Range@PrimePi@p + 1]}, {p, Prime@Range@PrimePi@100}]];

(* -- Part 3: record scans; K via Lemma 1 -- *)
Kof[m_] := Min[Floor[Floor[Log[#[[1]], m + 1]]/#[[2]]] & /@ FactorInteger[m]];
(* 3a: n = m+1 restricted to prime powers (original filter) *)
rec = 0;
Do[If[PrimePowerQ[n] && Kof[n - 1] > rec, rec = Kof[n - 1];
   Print["prime-power record: n=", n, "  K=", rec, "  n-1=", FactorInteger[n - 1]]],
  {n, 3, 2*10^6}];
(* 3b: unrestricted *)
rec = 0;
Do[If[Kof[n - 1] > rec, rec = Kof[n - 1];
   Print["unrestricted record: m=", n - 1, "  K=", rec, "  ", FactorInteger[n - 1]]],
  {n, 3, 2*10^6}];

(* -- Part 4: variant n^k | lcm(1..n) -- *)
condN[n_, k_] := AllTrue[FactorInteger[n], #[[1]]^(k #[[2]]) <= n &];
Print["variant k=1 holds for all n<=200: ", AllTrue[Range[2, 200], condN[#, 1] &]];
Print["variant k=2 hits among prime powers <=5000 (expected none): ",
  Select[Select[Range[2, 5000], PrimePowerQ], condN[#, 2] &]];
Print["variant k=2 <=> P(n)^2<=n on squarefree n<=5000: ",
  AllTrue[Select[Range[2, 5000], SquareFreeQ],
    (condN[#, 2] === (FactorInteger[#][[-1, 1]]^2 <= #)) &]];
Print["variant k=2 fails the naive P(n)^2<=n reading at n=4 (needs 2^4<=4): ",
  {condN[4, 2], FactorInteger[4][[-1, 1]]^2 <= 4}];
