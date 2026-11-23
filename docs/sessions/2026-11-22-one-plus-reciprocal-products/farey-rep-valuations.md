# p-adic valuations of Rep over the Farey sequence

**Provenance:** Jan, 2026-11-24: "neuměl bys prosím určit p-adické valuace následujícího součinu?"

```wolfram
Rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a]
seq[n_] := Rep[Drop[FareySequence[n], 1]] // FactorInteger
```

P(n) := Rep[F_n ∖ {0}] = ∏ (h + k)/h over reduced h/k with 1 ≤ h ≤ k ≤ n.
**State of this file:** §1 (proofs) written first and checked by `scripts/60_farey_rep_valuations.wl`
(`data/60_output.txt`), which also showed integrality for n ≤ 80 (unexpected, post hoc). §2 pre-registered before
`scripts/61_farey_integrality.py`; §3 holds its results.

## 1. Closed form ✅

**Step.** P(k)/P(k−1) = ∏_{h<k, (h,k)=1} (k + h)/h (for k = 1: 2). The numerators are the m ∈ (k, 2k) prime to k and the
denominators the m ∈ (0, k) prime to k. With ∏_{m ≤ N, (m,k)=1} m = ∏_{d|k} (d^{⌊N/d⌋} ⌊N/d⌋!)^{μ(d)} (Möbius over the
common divisor) the powers of d cancel:

  P(k)/P(k−1) = ∏_{d | k} C(2k/d, k/d)^{μ(d)}.

**Product.** Putting k = jd and summing μ(d) over d ≤ n/j:

  P(n) = ∏_{j=1}^{n} C(2j, j)^{M(⌊n/j⌋)},  M = Mertens function, M(x) = Σ_{d ≤ x} μ(d).

**Valuations.** With κ_p(j) = v_p(C(2j, j)) = the number of carries when j + j is added in base p (Kummer):

  v_p(P(n)) = Σ_{j ≤ n} M(⌊n/j⌋) κ_p(j).

Equivalently, by Legendre, v_p(P(n)) = Σ_{i≥1} W(n, p^i) with
W(n, m) = Σ_{j ≤ n, j mod m ≥ m/2} M(⌊n/j⌋) = #{coprime h ≤ k ≤ n : m | h + k} − #{coprime h ≤ k ≤ n : m | h}.

**Consequences.**
- p > 2n: v_p = 0. n < p ≤ 2n: v_p = n − (p − 1)/2 (pairs h + k = p; checked n ≤ 200).
- A step k with p | k contributes nothing to v_p (no m prime to k is divisible by p).
- Example n = 10: 2⁵ 3² 5 7 11⁵ 13⁴ 17² 19.

Checks (`data/60_output.txt`): product formula n ≤ 80, step formula k ≤ 80, valuation formula for the first 15 primes
and n ≤ 60, step vanishing p ≤ 13 and k ≤ 300. Not checked in the literature; products of Farey fractions and their
link to the Mertens function are a known theme (the formula is one Möbius inversion), so no claim of novelty.

## 2. Pre-registered hypotheses (before `scripts/61_farey_integrality.py`)

Post hoc observation (script 60): P(n) is an integer for n ≤ 80, although M(⌊n/j⌋) < 0 for many j and the single steps
are not integers (P(4)/P(3) = 35/3).

- **H1 🤔** P(n) is an integer for all n; test n ≤ 3000, all primes p ≤ 2n.
- **H2 🤔 (stronger)** W(n, m) ≥ 0 for every m ≥ 2 (prime power or not), n ≤ 400: among coprime pairs h ≤ k ≤ n, at
  least as many have m | h + k as have m | h. Falsified by any negative value; if it holds, look for an injection.

## 3. Results

*(empty until the run)*
