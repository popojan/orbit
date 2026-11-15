# Lychrel numbers and the 196 problem

**Written:** 2025-12-12 · **Revised:** 2026-11-15 (records and history corrected, formalisation added)
**Status of the problem:** open in base 10
**Verification script:** [`lychrel-196.wl`](lychrel-196.wl) — all checks PASS
**Source dumps:** `papers/wikipedia-lychrel-number.txt`, `papers/mathpages-dseal-letter.txt`,
`papers/dolbeau-p196-archive.txt`, `papers/wikipedia-van-der-corput-sequence.txt`,
`papers/wikipedia-reciprocal-polynomial.txt`

---

## The process

Take a positive integer, write it in base $g$, reverse the digits, add the reversed number to the
original, and repeat until the result reads the same in both directions (a *palindrome*):

```
57 + 75 = 132,   132 + 231 = 363   (palindrome after 2 steps)
89 → ... → 8813200023188            (palindrome after 24 steps)
196 → 887 → 1675 → 7436 → 13783 → ...   (no palindrome known)
```

A **Lychrel number** is a number for which no palindrome ever appears. **196 is the smallest number
in base 10 for which none is known.** No number in base 10 has been proved to be Lychrel; in some
other bases there are proofs (see *Other bases* below). The name was coined by Wade Van Landingham.

The behaviour is a property of the base, not of the number: 196 reaches a palindrome in every base
from 2 to 16 except 10, within four steps (in base 13 it *is* a palindrome, $121_{13}$) — check **L8**.

In the Wolfram Language the two ingredients are built in:

```wolfram
step[n_, g_] := n + IntegerReverse[n, g]
palQ[n_, g_] := IntegerReverse[n, g] == n
NestWhileList[step[#, 10] &, step[89, 10], ! palQ[#, 10] &]   (* 24 terms, ends in 8813200023188 *)
```

---

## History and records

The earliest known reference to the 196 problem is D. H. Lehmer, *Sphinx* (Bruxelles) **8** (1938),
12–13 (according to a comment in OEIS A006960; not inspected). The reference lists consulted also
give Martin Gardner's *Mathematical Circus* (1979) and F. Gruenberger's *Scientific American* column
of April 1984, and in the 1980s search programs for it appeared in home-computer magazines.

Computations on the trajectory of 196, none of which found a palindrome:

| when | who | iterations | digits reached | digits per iteration |
|---|---|---|---|---|
| 12 Aug 1987 – 24 May 1990 | John Walker | 2,415,836 | 1,000,000 | 0.41394 |
| 1995 | Tim Irvin (with Larry Simkins) | | 2,000,000 | |
| May 2000 | Jason Doucette | | 12.5 million | |
| 1 May 2006 | Wade VanLandingham | 724,756,966 | over 300 million | 0.41393 |
| 2 Oct 2011 | Romain Dolbeau | 10⁹ | 413,930,770 | 0.41393 |
| Feb 2015 | Romain Dolbeau | | 10⁹ | |

The last column is computed here from the two before it. The three independent records agree on the
rate, about **0.4139 digits gained per step** (a factor $10^{0.4139}\approx 2.59$ per step); the first
10 000 steps give 0.4156 (check **L5**). A. H. M. Smeets records the same figure, 0.414, in OEIS
A006960 as an observation for every reverse-and-add trajectory in base 10. It is tempting to read
0.414 as $\sqrt2-1=0.41421$; the records, with $10^9$ steps behind them, say 0.41393, so it is not.

So the present state is: one billion digits, no palindrome, no proof, and no algorithm known that
avoids carrying out the additions one by one.

---

## Formalising the reversal

Let $n$ have digits $d_{L-1}\dots d_1d_0$ in base $g$, and let $P(x)=\sum_{i<L} d_i x^i$ be its
*digit polynomial*, so that $n=P(g)$. Three descriptions of the reversed number agree (checks **L1**).

**1. Digits.** $\operatorname{rev}(n)=\sum_{i<L} d_i\,g^{L-1-i}$.

**2. The reciprocal polynomial.** $\operatorname{rev}(n)=P^*(g)$ with

$$P^*(x)=x^{L-1}P(1/x).$$

Reversal replaces the evaluation point $g$ by $1/g$ and rescales. $P^*$ is the classical *reciprocal
polynomial*: its roots are the reciprocals of the roots of $P$.

**3. Mirror image across the radix point.** Write the digits behind the point in the opposite order:

$$\varphi_g(n)=\sum_{i<L} d_i\,g^{-i-1}\in[0,1),\qquad \operatorname{rev}(n)=g^{L}\,\varphi_g(n).$$

$\varphi_g$ is the *radical inverse*; the numbers $\varphi_g(1),\varphi_g(2),\dots$ are the van der
Corput sequence (1935), the basic low-discrepancy sequence. Unlike $\operatorname{rev}$ it does not
depend on the length $L$, and for a prime $p$ the same formula makes sense for infinitely many digits:
it is the **Monna map** (A. F. Monna, 1952)

$$\varphi_p:\ \mathbb Z_p\to[0,1],\qquad \sum_{i\ge0}a_ip^i\ \mapsto\ \sum_{i\ge0}a_ip^{-i-1},$$

which is surjective and not injective (Weiß 2024). It is continuous: if $x\equiv y \pmod{p^k}$, the
first $k$ digits agree and $|\varphi_p(x)-\varphi_p(y)|\le p^{-k}$. So $p^k\to0$ in $\mathbb Z_p$ goes to
$p^{-k-1}\to0$, and $p^k-1\to-1$ goes to $1-p^{-k}\to1=\varphi_p(-1)$.

In words: **digit reversal exchanges the $p$-adic end of the expansion (the low digits, where
divisibility lives) with the real end (the high digits, where size lives).**

---

## Formalising palindromes

$n$ is a palindrome when $P=P^*$, i.e. when its digit polynomial is *self-reciprocal* (also called
palindromic): $d_i=d_{L-1-i}$. Equivalently $n=g^L\varphi_g(n)$. Two classical facts about such
polynomials translate directly (checks **L2**).

**Even number of digits.** A self-reciprocal polynomial of odd degree is divisible by $x+1$
($P(-1)=-P(-1)$). Hence every palindrome with an even number of digits is divisible by $g+1$ — the
familiar "divisible by 11" in base 10.

**Odd number of digits, $L=2m+1$.** Pair the terms around the middle:

$$P(x)=x^m\Bigl(c_0+\sum_{i=1}^m c_i\,(x^i+x^{-i})\Bigr),\qquad c_i=d_{m+i}=d_{m-i},$$

and $x^i+x^{-i}=2\,T_i\!\bigl(\tfrac{x+1/x}{2}\bigr)$ with $T_i$ the Chebyshev polynomial. So

$$n=g^m\Bigl(c_0+2\sum_{i=1}^m c_i\,T_i\!\bigl(\tfrac{g+1/g}{2}\bigr)\Bigr):$$

a palindrome is $g^m$ times a Chebyshev expansion, in the single variable $g+1/g$, whose coefficients
are the digits read from the middle outwards.

---

## One step is "symmetrise, then carry"

With these words the step $n\mapsto n+\operatorname{rev}(n)$ has two parts (checks **L3**).

1. **Symmetrise.** $n+\operatorname{rev}(n)=(P+P^*)(g)$, and $P+P^*$ is *always* self-reciprocal. Its
   coefficients $d_i+d_{L-1-i}$ lie between 0 and $2g-2$.
2. **Carry.** Bring the coefficients back to the range $0..g-1$.

If no coefficient reaches $g$, nothing is carried and the result is a palindrome at once. That is
the overwhelmingly common way to succeed: of the 15 280 numbers below $10^5$ that give a palindrome
in one step, 15 120 do so without a carry and 160 with one (e.g. $56+65=121$).

The difficulty is the second part. Symmetrising is linear and respects the mirror symmetry;
**carrying goes in one direction only, towards the high digits**, and so breaks it. Every iterate is
the value at $g$ of a palindromic polynomial with coefficients up to $2g-2$; a Lychrel number is one
for which the carry-normalised form is never palindromic. Nothing in the formalism controls how
carries interact with the symmetry, and that is exactly the part that is open.

The same "carry-free means polynomial" idea has been used for multiplication: Ezerman, Meyer and
Solé (2015) call a pair $(A,B)$ *polynomial* when the product $AB$ can be computed without carry, and
show that then $\operatorname{rev}(AB)=\operatorname{rev}(A)\operatorname{rev}(B)$.

---

## The two congruences, and why they do not help

Since $g\equiv1 \pmod{g-1}$ and $g\equiv-1\pmod{g+1}$, a number is congruent to $P(1)$ resp. $P(-1)$,
and $P^*(1)=P(1)$, $P^*(-1)=(-1)^{L-1}P(-1)$. Therefore (checks **L4**)

$$\operatorname{rev}(n)\equiv n \pmod{g-1},\qquad \operatorname{rev}(n)\equiv(-1)^{L-1}\,n \pmod{g+1}.$$

**Modulo $g-1$ the process is doubling:** $n_t\equiv 2^t n_0$. For 196 ≡ 7 (mod 9) the iterates run
through 7, 5, 1, 2, 4, 8, … and are never divisible by 3.

**Modulo $g+1$:** if $n$ has an even number of digits, $n+\operatorname{rev}(n)\equiv0$; if odd,
$n+\operatorname{rev}(n)\equiv 2n$. So divisibility by $g+1$, once acquired, is never lost, and it is
acquired at the first iterate of even length. For 196 that iterate is 1675, so **every term from
7436 on is divisible by 11** (checks **L5**, first 10 000 iterates). The 2025 version of this note
said the sum "often inherits" divisibility by 11; the exact statement is the one above.

Neither congruence obstructs a palindrome: palindromes of odd length occur in every residue class,
and those of even length are divisible by $g+1$ anyway. The reason is structural. The congruences see
only the two numbers $P(1)$ and $P(-1)$; being a palindrome is a condition on all coefficients after
carrying.

---

## Other bases

**Base 2.** The seed $22=10110_2$ never reaches a palindrome: after $4k$ steps the number consists
of `10`, then $k+1$ ones, then `01`, then $k+1$ zeros, and none of the numbers in between is a
palindrome. Checked here for $k\le60$ (checks **L6**); the general statement is an induction on this
pattern (MathPages), and has been machine-checked in Lean 4 (Gaudin 2026, according to the record's
description; the files are not public). Every $m<22$ reaches a binary palindrome, so 22 is the
least seed.

**Powers of 2.** MathPages states palindrome-free cycles of length $2(k+1)$ in base $2^k$, with the
example 255 in base 4 (not recomputed here; the patterns are given there as images).

**Sporadic solutions.** In January 1996 David Seal posted to `rec.puzzles` explicit families in
bases 4, 11, 17 and 26, and asserted one in base 20 (a number of more than 200 digits that he did not
transcribe). Each is a digit pattern with a block of $k$ repeated digits that returns to itself with
a longer block after a fixed number of steps:

| base | pattern | returns after | block grows by |
|---|---|---|---|
| 4 | `103320200023` `2`ᵏ⁺² `302333113230` | 6 steps | 3 |
| 11 | `1246277` `a`ᵏ `a170352495681825a5026571a506181864a5143171` `0`ᵏ `0872542` | 6 steps | 1 |
| 17 | `10023ab83e3b983cfgec556g4g010` `0`ᵏ `0fgcg10fg505gf020cgf` `g`ᵏ `gg11g4f655ddggb299b3d38bb320g` | 6 steps | 1 |
| 26 | `1n5ela6c` `p`ᵏ `p6e7` `0`ᵏ `0d59me5n` | 4 steps | 1 |

All four were recomputed here for $k=1..12$, with no palindrome on the way (checks **L7**). That
confirms the transcription and the instances; the proof for all $k$ is the observation that the
carries inside the repeated block are the same for every $k$.

**What "proved" means here.** These are proofs that *some* number in the base is Lychrel, and the
numbers are large (Seal's base-11 family starts beyond 50 digits). The *smallest* candidate in each
base is a different matter: OEIS A060382 lists them (22, 103, 290, 708, 1079, …, **196** for base 10,
1011 for base 11) and notes that only the base-2 value is proved.

Why base 2 and not base 10: with digits 0 and 1 the carry pattern of a suitable seed becomes
periodic, which is what the induction exploits. In base 10 the carries of the 196 trajectory show no
pattern that anyone has been able to describe.

---

## Small facts about 196

$196=14^2=2^2\cdot7^2=400_7$; $196+691=887$ is prime; $887+788=1675=5^2\cdot67$ (checks **L8**).
None of this is known to bear on the problem.

### Non-connection to the 290-theorem

Both involve "special" numbers between 190 and 300, and that is all:

| | 196 problem | 290-theorem |
|---|---|---|
| depends on the base | yes | no |
| structure | digit manipulation | quadratic forms |
| status | open | announced 2005 (Bhargava–Hanke); the proof is a preprint, unpublished as of 2026 |

---

## Sources

Verified this session (2026-11-15); dates and figures as given by the sources named.

- [Lychrel number, Wikipedia](https://en.wikipedia.org/wiki/Lychrel_number) — definition, name,
  Walker's dates and message, the chain of records up to Dolbeau, the base-2 pattern, the list of
  bases with proofs.
- [The p196_mpi page (R. Dolbeau), archived 2016](https://web.archive.org/web/20161020091408/http://www.dolbeau.name/dolbeau/p196/p196.html)
  — "one billion [iterations] (over 413M digits), a milestone reached on October 2, 2011"; "A billion
  digits was reached in february 2015".
- [196-Algorithm, MathWorld](https://mathworld.wolfram.com/196-Algorithm.html) — Walker's 2,415,836
  iterations and 1,000,000 digits; VanLandingham's 724,756,966 iterations and more than 300 million
  digits (1 May 2006); the value 8813200023188 for 89.
- [Digit Reversal Sums Leading to Palindromes, MathPages](https://www.mathpages.com/home/kmath004/kmath004.htm)
  — the base-2 induction, base 4 (255), cycles of length $2(k+1)$ in base $2^k$; "no one knows how to
  construct a similar example for the base 10".
- [David Seal's sporadic solutions, MathPages](http://www.mathpages.com/home/dseal.htm) — the
  `rec.puzzles` posting of January 1996 with the patterns for bases 4, 11, 17, 26 and the remark on
  base 20; recomputed in **L7**.
- OEIS [A006960](https://oeis.org/A006960) (trajectory of 196; the Lehmer 1938 reference; Smeets's
  0.414 digits per step), [A023108](https://oeis.org/A023108) (candidates), [A060382](https://oeis.org/A060382)
  (least seed per base; "Only a(2) is proved").
- [F. Gaudin, *A060382 — machine-verified conditional specification … in Lean 4*, Zenodo, 9 Nov 2026](https://zenodo.org/records/24084450)
  — description only (files restricted): certified $a(2)=22$, nothing claimed for base 10.
- [Van der Corput sequence, Wikipedia](https://en.wikipedia.org/wiki/Van_der_Corput_sequence) — the
  radical inverse formula; van der Corput 1935.
- [C. Weiß, *P-adic Poissonian Pair Correlations via the Monna Map*, arXiv:2406.13255](https://arxiv.org/abs/2406.13255)
  — definition of the Monna map $\mathbb Z_p\to\mathbb R$, surjective, not injective, $x_n=\varphi(n)$ is
  the van der Corput sequence.
- [Reciprocal polynomial, Wikipedia](https://en.wikipedia.org/wiki/Reciprocal_polynomial) —
  self-reciprocal = palindromic; $q+q^*$ is palindromic; odd degree implies divisibility by $x+1$.
- [M. F. Ezerman, B. Meyer, P. Solé, *On Polynomial Pairs of Integers*, J. Integer Seq. 18 (2015), Art. 15.3.5, arXiv:1210.7593](https://arxiv.org/abs/1210.7593)
  — abstract only.
- Cited by the above, **not** inspected directly:
  - D. H. Lehmer, "Sujets d'étude. No. 74", *Sphinx* (Bruxelles) **8** (1938), 12–13
  - M. Gardner, *Mathematical Circus*, Knopf 1979, pp. 242–245
  - F. Gruenberger, "How to handle numbers with thousands of digits, and why one might want to",
    *Sci. Amer.* **250** (4), April 1984, 19–26
  - J. Walker, "Three Years of Computing: Final Report on the Palindrome Quest";
    T. Irvin, "About Two Months of Computing"
  - A. Monna, "Sur une transformation simple des nombres p-adiques en nombres réels",
    *Indag. Math.* **14** (1952), 1–9

**Proved in this note** (elementary, and checked numerically): the three forms of the reversal, the
Chebyshev form of odd-length palindromes, the continuity of $\varphi_p$, the two congruences and
their consequences for the trajectory of 196.

**Not verified:**

- The induction proofs for all $k$ in bases 2, 4, 11, 17, 26 (instances only, see **L6**, **L7**), and
  the base-20 family, which Seal did not write down.
- That the Monna map carries Haar measure on $\mathbb Z_p$ to Lebesgue measure on $[0,1]$. Citing
  papers credit this to Monna; no source consulted here states it with a proof.
- R. Kuitché, "Lychrel Numbers in Base 10: A Probabilistic Approach" (ResearchGate, 2024): found by
  search, not read. A probabilistic argument is not a proof that a Lychrel number exists.
- Whether the record has been extended beyond one billion digits since 2015. Two searches found
  nothing newer.

---

## Related in Orbit

- [290-Theorem](290-theorem.md) — unrelated, compared above
- [Small numbers: what the intuition can and cannot mean](../sessions/2025-12-12-vymazalova-reflections/small-numbers-conjecture.md)
  — 196 appears there as a small number about which nothing is known
- Chebyshev polynomials in the variable $(x+1/x)/2$ recur across the paclet (square-root
  rationalisations, Pell); the palindrome form above is the same substitution, here only as a
  rewriting.
