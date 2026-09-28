# The unit-fraction walk is the lower semiconvergent path: literature, the complementary pair EF(q) ∪ EF(1−q), and a dictionary to digital straight lines for the Beatty ballot theorem

**Date:** 2026-09-28
**Papers touched:** read during the session; applied afterwards (same day, Jan's go-ahead):
`egyptian-fractions-telescoping.tex` — Remark [Best approximations from below] (R1, R2) and a Related Work
subsection on Bleicher's Farey-series method (R1′); `beatty-ballot.tex` — Remark [Digital straight lines] (R3);
`references.bib` — Bleicher 1972, Beck–Bleicher–Crowe 1968, Bleicher–Erdős 1976, Hančl–Turek 2019,
Richards 1981, Debled-Rennesson–Reveillès 1995, de Vieilleville–Lachaud 2006
**Scripts:** [`complement-probe.py`](complement-probe.py), [`leaning-vs-ballot.py`](leaning-vs-ballot.py)
**Side document:** [`literature.md`](literature.md) — annotated bibliography with links and BibTeX
**Related sessions:** [`2026-09-24-tri-normalization-farey`](../2026-09-24-tri-normalization-farey/README.md)
(lo/hi are the Stern–Brocot parents; R13 there: the unary walk is the CF read as runs),
[`2026-08-14-egypt-selfsimilarity-multiplexing`](../2026-08-14-egypt-selfsimilarity-multiplexing/README.md)
(§1 already lists rate splitting and never-over-reporting lower bounds as applications of the monotone walk),
[`2026-09-22-irrational-slopes-local-law`](../2026-09-22-irrational-slopes-local-law/README.md)
(the sharp local law of $C$ is driven by the best one-sided rational),
[`2025-12-10-cf-egypt-equivalence`](../2025-12-10-cf-egypt-equivalence/README.md)
**Egypt repo, same day (branch `greedy-split-parser-tests`):** rational tuples via a single Euclid pass
(4–8× faster, identical output), `-x/--hex` output, buffered stdout; `wl/Egypt.wl` `RawFractions`
rebuilt from `ContinuedFraction` (110× at 10k bits, modinv kept as `RawFractionsModInv`).

---

## Starting point

Jan, in the egypt repo, after a day of profiling: "still looking for the application where
monotonically decreasing a rational by unit fractions is needed — CF oscillates above and below,
while the raw tuple generates a possibly very long sequence of positive unit fractions to be
subtracted one by one." Then: a medium literature review on the terms I had used (one-sided
Diophantine approximation, semiconvergents, Farey neighbours, Stern–Brocot, Bresenham, calendars,
pinwheel scheduling, irrationality of unit-fraction series); then the inversion "compute EF(q)
and EF(1−q) — do both together give more than the union?"; then "digital straight lines are close
to orbit's Beatty lattice-path work and $C(\alpha)$ — can we benefit from a synthesis?"

**Protocol note.** Interactive session; hypotheses were stated and tested in the same turn.
Predictions written before running `leaning-vs-ballot.py` are quoted verbatim in R3.

**Gate-check on the whole direction (channel match).** The unit-fraction walk is a
*re-encoding of the value* of $a/b$ (the tool's expanded list is a bijection with $a/b$,
inverse in $O(M(n)\log n)$). So no question about $a/b$ is answerable from the walk and not
from $a/b$; what the walk can be is a *precomputed answer* to questions whose answer $a/b$
hides behind a gcd. The session therefore asks only: precomputed answer to *which* question,
and who already asked it.

---

## Results

| # | Statement | Tag |
|---|-----------|-----|
| R1 | Term-by-term partial sums of the walk are exactly the best approximations of $q$ from below (lower semiconvergents); each unit fraction is a Farey-neighbour gap | ✅ one-line algebra + 🔬 |
| R1′ | This is Bleicher's Farey-series method (1968/1972) with the arithmetic progressions in closed form; the paper's $b^2$ denominator bound is Bleicher's $b(b-1)$ | ✅ literature |
| R2 | EF(1−q) has tuples $(1,1,1,a_1{-}1)$, $(q_{2k-1},q_{2k},1,a_{2k+1})$; its partial sums complement to the best *upper* approximations; the two walks interleaved are the Stern–Brocot path with brackets of width $1/(q_Lq_U)$ | ✅ (classical CF of $1-q$) + 🔬 Farey(300) |
| R2′ | EF(q) ∪ EF(1−q) always sums to 1; denominators collide in 9.3 % of reduced $a/b$, $b\le300$ (first: $1/6$ vs $5/6$, $1\cdot6=2\cdot3$) | 🔬 27 396 cases |
| R2″ | EF(1−q) is recoverable from EF(q) in $O(1)$ per tuple: $a_{2k+1}=(v_{k+1}-v_k)/u_{k+1}$ — the pair carries no new information, only the pairing | ✅ |
| R3 | Beatty ballot hits ↔ leaning points of the digital line: direct hits = record minima of $\{x/\alpha\}$ = slope changes of the Debled-Rennesson–Reveillès recogniser; shadow hits = record maxima = its lower-leaning registrations | 🔬 6 irrationals, $x\le3000$ |
| R4 | For the tool's irrational path, the tuple stream is a truncation with a spurious tail: at `-p 512` only 124 of 199 tuples of $\sqrt{13}$ match the true CF | 🔬 (falsifies my own earlier claim) |
| R5 | The literature already contains the one-sided sequence under five names; no deployed application needs the full lower walk; the value is the bridge | ✅ survey, see `literature.md` |

### R1. What the monotone sequence is

Inside a tuple $(u,v,1,j)$ with $u=q_{2k-2}$, $v=q_{2k-1}$, the first $m$ terms telescope to
$m/(u(u+mv))$, and

$$\frac{p_{2k-2}}{q_{2k-2}}+\frac{m}{q_{2k-2}\,(q_{2k-2}+m\,q_{2k-1})}
=\frac{p_{2k-2}+m\,p_{2k-1}}{q_{2k-2}+m\,q_{2k-1}}$$

by $p_{2k-1}q_{2k-2}-p_{2k-2}q_{2k-1}=+1$. So every partial sum of the expanded list is a lower
intermediate fraction, in order, and every unit fraction is $1/(q\,q')$ for two consecutive
Farey neighbours on the lower side. By Khinchin Thm. 15, Richards (1981) and Hančl–Turek (2019,
Thm. 4.1), those are precisely *all* best approximations of $q$ from below. The "possibly very
long sequence" is then a property of the object, not of the encoding: between consecutive even
convergents there are $a_{2k}$ best lower approximations, and $M_{9689}/M_{9941}$ really has
$2^{9437}$ of them with denominators in one arithmetic progression.

Check: $7/19 \to 1/3,\ 4/11,\ 7/19$; $4\cdot3-1\cdot11=1$, $7\cdot11-4\cdot19=1$.

**Self-adversarial:** every Egyptian expansion is monotone (positive terms), so "monotone" is not
the distinguishing feature; *which* monotone sequence is. That answer is classical
(R1′), so R1 is an identification, not a theorem.

### R2. The complementary walk

With $q=[0;a_1,a_2,\dots]$, $a_1\ge2$: $1-q=[0;1,a_1-1,a_2,a_3,\dots]$, whose convergent
denominators are $1,1,q_1,q_2,\dots$ (for $a_1=1$ the leading tuple is empty and the formula still
holds). Hence the tuples above, and:

- **Upper path.** $1-$(partial sums of EF($1-q$)) are the best approximations of $q$ from above.
  For $7/19$: lower $1/3, 4/11$; upper $1/2, 2/5, 3/8$; interleaved by the CF runs this is the
  Stern–Brocot path L,U,U,U,L.
- **Brackets.** At every stage $U-L = 1/(q_Lq_U)$ and the next fraction is the mediant; the
  bracket widths $1/6,1/15,1/24,1/88$ for $7/19$ are in neither list. That, and the order, is what
  the pair adds beyond the union: Richards' ping-pong with both paddles.
- **Sum 1, not always distinct.** `complement-probe.py 300`: 27 396 reduced fractions, sum $=1$ in
  all, denominator collisions in 2 542 (9.3 %), first at $1/6$: lower gap $1/(1\cdot6)$ equals upper
  gap $1/(2\cdot3)$. After the tool's duplicate fix each $q$ gives an Egyptian representation of 1
  with denominators $< b^2$; nothing beyond that was found.
- **No new information (R2″).** Egypt could emit the whole path as
  $T_k=(q_{k-1},q_k,1,a_{k+1})$, $k\ge0$; even $k$ = lower steps, odd $k$ = upper steps.

### R3. Dictionary: Beatty ballot hits are the leaning points of the digital line

Setting of `beatty-ballot.tex`: $\alpha>1$, $S(x)=\lfloor x/\alpha\rfloor$; ballot hits at the
numerators $p$ of convergents and semi-convergents, direct if $p/q>\alpha$ ($S(p)=q$), shadow if
$p/q<\alpha$ ($S(p)=q-1$). The points $(x,S(x))$ are the floor digitisation of the line of slope
$1/\alpha$, the object of Reveillès' arithmetic geometry.

**Pre-registered (verbatim, before running):** "record points of the fractional part of $x/\alpha$
coincide exactly with the ballot hits, with record minima the direct case and record maxima the
shadow case; the slope updates of the Debled-Rennesson recogniser are only a subsequence of those."

**Outcome** (`leaning-vs-ballot.py`, $\alpha\in\{\varphi,\sqrt2,e,\sqrt3+1,e^2,\pi\}$, $x\le3000$,
80-digit arithmetic):

| statement | result |
|---|---|
| record minima of $\{x/\alpha\}$ (excluding $x=1$) $=$ direct hits | ✅ 6/6 |
| record maxima (excluding the trivial run $x<a_0$) $=$ shadow hits | ✅ 6/6 |
| recogniser slope changes $=$ direct hits, all of "upper weakly exterior" kind | ✅ 6/6 |
| new characteristic slope at a change $=$ that hit's $q/p$ | ✅ 6/6 |
| recogniser lower-leaning registrations (after init, $x\ge a_0$) $=$ shadow hits | ✅ 6/6 |

So the prediction held, and the "subsequence" is sharp: the recogniser changes slope at
*exactly* the direct hits and never at a shadow hit. Reason: all points lie on or below the
line, so only the upper side ever has a weakly exterior point; a shadow hit is a lower leaning
point of the characteristics current at that moment. The paper's direct/shadow asymmetry is the
upper/lower leaning asymmetry of a one-sided digitisation.

**Self-adversarial.** (i) The record-point half is classical (records of $\{x\theta\}$ sit at the
denominators of best one-sided approximations), and the theorem in the paper already places hits
at semi-convergents; R3 is a *dictionary*, not new mathematics. (ii) Computationally nothing is
gained: the recogniser is $O(1)$ per $x$, i.e. $O(p)$ per hit, while the CF gives hits in
$O(\log)$ each. (iii) What is gained: the correct related-work citations for the Beatty ballot
paper (Debled-Rennesson–Reveillès 1995; de Vieilleville–Lachaud 2006, where slope evolution is
shown to be a Stern–Brocot walk; Berstel et al. 2008 for Christoffel words, already cited via
Lothaire), and, in the other direction, a counting invariant at leaning points (the ballot number
$\binom{p+q-1}{q}/p$) that the digital-geometry literature does not seem to state.
(iv) Only irrational $\alpha$ were tested; rational slopes enter a periodic regime not covered.

### R4. Egypt's irrational output is a truncation with a spurious tail

Claimed earlier in the day: "for irrationals the tuple stream is exact where $a/b$ is a
truncation." False for what the tool computes: it takes a $p$-bit rational, so its CF has a
spurious tail.

| input | tuples emitted | matching the true CF | exact period |
|---|---|---|---|
| $\sqrt{13}$, `-p 512` | 199 | 124 | 5 |
| $\sqrt{13}$, `-p 2048` | 781 | 495 | 5 |
| $\sqrt{4729494}$, `-p 512` | 157 | 80 | 92 |
| $\sqrt{4729494}$, `-p 2048` | 636 | 320 | 92 |

The exact object for a quadratic irrational is the period of the quotients from the integer
$(P,Q)$ recurrence, which needs no precision parameter; the tuples are not periodic (their
$u,v$ grow), only the $j$'s are. Recorded as an egypt-side option; Jan: not needed now.

### R5. What the literature review found (details in `literature.md`)

- The walk is Bleicher's Farey-series method; **`references.bib` lacks Bleicher 1972,
  Bleicher–Erdős 1976, Vose 1985, Tenenbaum–Yokota 1990, Bloom–Elsholtz 2022** — the first two
  belong in the telescoping paper's related work.
- Best one-sided approximations: Khinchin Thm. 15; Richards 1981 (Farey ping-pong = the two
  walks of R2); Hančl–Turek 2019 (explicit one-sided theorem).
- The nearest active thread is *best Egyptian underapproximation* (Erdős–Graham; Nathanson
  2023; Chu 2024; Kovač 2025; Kovač–Tang 2026, Erdős Problem 206): optimise over all $k$-term sums
  below $x$. Different object from the walk (best *single* fractions from below), same side.
- Applications where the one-sided sequence is native: digital straight lines (strong, R3);
  Bresenham / leap years / Euclid (Harris–Reingold 2004, Shallit 1994; calendars pick
  semiconvergents such as $97/400$; the Metonic $7/19$ is a convergent); pinwheel and windows
  scheduling (Kawamura's $5/6$ proof 2024; Bar-Noy–Ladner–Tamir "unit-fractions bin packing") —
  weak fit, nothing there prefers CF-induced periods.
- Irrationality criteria for positive unit-fraction series (Erdős–Straus, Badea, Hančl–Tijdeman)
  all need at least doubly-exponential denominators; the unrolled walk has polynomial growth in
  the $q_n$ and sits outside every criterion.

---

## Considered and rejected

- **"Monotone drain by unit fractions" as a new application class.** Monotone is every Egyptian
  expansion; the specific sequence is classical (R1). Killed as a *new* class; survives as the
  bridge to one-sided approximation.
- **EF(q) ∪ EF(1−q) as a distinct-denominator representation of 1.** ❌ 9.3 % collisions (R2′).
- **"Tuple stream exact for irrationals".** ❌ R4.
- **Recogniser slope changes = all ballot hits.** ❌ exactly the direct half (R3).
- **Spectral / DCT representation of the unit-fraction list** (asked in the egypt repo). The
  denominators inside a tuple are a degree-2 polynomial in $k$; the exact sparse basis is the
  finite-difference basis, i.e. $(u,v,j)$ itself; a DCT of a quadratic is dense and inexact.
  FFT already acts inside GMP. Killed.

## Open (gated)

- **$q_\mp(\alpha,\varepsilon)$ of the sharp local law is a digital-geometry quantity.** The
  smallest denominator of a rational in a one-sided interval is what the DSL "preimage" /
  Farey-fan machinery computes (McIlroy 1985; Dorst–Smeulders 1984; Sivignon et al. 2014 use the
  Farey fan for sub-segment characteristics in logarithmic time). Speculative: would need to
  check whether the Farey-fan description gives $q_\mp$ in closed form on each plateau before any
  use in `lattice-paths-beatty-barrier.tex`. Channel match plausible (same object), not verified.
  **→ Dug into the same evening:** [`2026-09-28-local-law-plateaus-family-factor`](../2026-09-28-local-law-plateaus-family-factor/README.md).
  The staircase is elementary (no fan needed) and the increment is an exact semiconvergent-family sum; closed.
- **Ballot numbers at leaning points** as a statement for the digital-geometry side: R3(iii).
  Would need a literature check that it is not already in the DSS-counting literature
  (Berenstein–Lavine style counts of digital segments) before writing anything.
