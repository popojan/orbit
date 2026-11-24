# Least sum of a product by merging the union of least-sum lists

**Provenance:** Jan, 2026-11-24:

```wolfram
R[x_] := SuperparticularRepresentation[x, Method -> "MinimalSum", "Solver" -> "ILP", "Expansion" -> 4]
J[x_] := Sort[Join @@ x]
iR[x_] := SuperparticularProduct[x]
J[R /@ {11/7, 13/11}]                                   (* {4, 7, 10, 11, 12}, sum 44 *)
{R@iR@{10, 11}, iR@{4, 10, 11}, iR@{2}, R[13/7], R@iR@{4, 5}}   (* {5}, 3/2, 3/2, {2, 7, 12}, {2} *)
```

"MinSum reprezentaci součinu udělat jako join minsum reprezentací a po dvojicích slučovat prvky tam, kde to ušetří
(a sloučený prvek má jediný člen v reprezentaci) … nebo to už dělá náš grafový algoritmus s A*?"

**State of this file:** written before `scripts/65_merge_descent.wl` was run; §3 holds results.

## 1. Setting

A **merge** replaces elements a, b of a list by c when (1 + 1/a)(1 + 1/b) = 1 + 1/c, i.e. c = ab/(a + b + 1) is an integer
(then c < min(a, b), so the sum drops by a + b − c). A **subset merge** replaces any subset whose product is
superparticular, (c + 1)/c, by c (Jan's {4, 10, 11} → {2}). Merge descent: start from R(r₁) ⊎ R(r₂), apply merges while
possible; *exhaustive* = best end state over all merge orders (memoised on the sorted list), *greedy* = always the merge
with the largest saving.

**Relation to the chain / A\* solver (README §35–37).** A list is a chain of integers c → c + c/a (cost a); a merge
shortcuts two consecutive steps into one. A* searches all chains from N·t to M·t and is exact for the given expansion
t; merge descent only shortcuts the one chain given by the union. So A* already contains every merge result, and merge
descent is a local, cheaper heuristic that needs the factor lists. Its use would be composing a product from known
pieces (e.g. incrementally, as in the Farey product), not replacing A*.

## 2. Pre-registered hypotheses

Test set: all r₁ ≤ r₂ from {m/n : 1 < m/n ≤ 2, n ≤ 12, reduced}; reference S(r₁r₂) = sum of
`SuperparticularRepresentation[r₁ r₂, Method -> "MinimalSum"]` (default solver).

- **H1 🤔** Exhaustive pair-merge descent is *not* exact: it misses S(r₁r₂) for some pairs (optimum needs elements that no
  merge of the union produces, i.e. a split first). Prediction: success rate between 70 % and 99 %.
- **H2 🤔** Subset merges (any subset → one element) succeed strictly more often than pair merges, but still not always.
- **H3 🤔** Greedy pair merging loses against exhaustive pair merging on some pairs (merge order matters, as Jan says:
  "mezilehlé kroky mohou být různé").
- **Remark (proved, not a hypothesis).** If both factors are prime-only (all coordinates ≥ 0) the union is already the
  least-sum list (README §10 union law), so no merge applies. Merges can only matter when some factor has a negative
  coordinate. Reported: the share of such pairs whose union is not optimal.

## 3. Results

`scripts/65_merge_descent.wl` → `data/65_output.txt`; post hoc `scripts/66_merge_failures_lns.wl` → `data/66_output.txt`.
46 rationals, 1081 pairs; no merge result ever fell below the reference (consistency check).

- **Union.** Already optimal for 681/1081 pairs. All 66 prime-only pairs are among them (remark of §2); of the 1015 pairs
  with a negative coordinate, 400 have a non-optimal union.
- **H1 ✅.** Exhaustive pair merging reaches the least sum for 1038/1081 (96.0 %), and for 357 of the 400 pairs where
  merging is needed. Not exact: 43 failures, mean excess 3.2. Jan's 11/7 · 13/11 is a success.
- **H2 ❌.** Subset merges never do better than pair merges here (1038 as well): every subset merge that occurred splits
  into pair merges, as {4, 10, 11} → {4, 5} → {2}.
- **H3 ❌.** Greedy (largest saving first) reaches the same 1038 and is never worse than the exhaustive search; merge order
  did not matter on this set.
- **Why it fails (post hoc).** The missing move is an *exchange*, not a merge: 10/9 · 3/2 = 5/3, union {2, 9} (sum 11),
  optimum {3, 4} (sum 7), same length. Factors most often involved: 11/7 (12), 10/9 (11), 11/9 (10), 9/7 (7). A local
  search that replaces a subset by its own least-sum list (exact solver on the sub-product, greedy to a fixed point)
  reaches 1055/1081 with subsets of size 2 and 1067/1081 with size ≤ 3: better, still not exact, and no longer free.
- **Certificate.** The lower bound f⁺ (README §37) equals the merge result for 195 of 1081 pairs (the optimum equals f⁺
  for 196). 843 merge results are optimal but cannot be certified this way. So f⁺ cannot decide when to fall back to A*.
- **Cost.** Reference solver for the 723 rationals involved: 7.8 s; all merge variants on all 1081 pairs: 0.05 s. The
  merge needs the factor lists, which here are part of the 7.8 s.

**Verdict.** Merging is a cheap local heuristic: about 100× faster once the factor lists are known, and right 96 % of the
time on this set. It is not what A* does: A* searches all chains and is exact, and every merge is a shortcut it
already contains. To make merging exact you would need a certificate of optimality, and f⁺ is too weak in 80 % of
cases. Possible use: a fast upper bound (incumbent) for the chain A* or the ILP. *Speculative, would need a check:*
whether that incumbent speeds up the Hybrid solver on the hard cases of §38.
