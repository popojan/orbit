# Constants from doubling recurrences: one curve, one doubling formula, one family of constants

**Date:** 2026-10-08
**Context:** follow-up of the session [`2026-10-07-double-angle-recurrence-linear-seed`](../sessions/2026-10-07-double-angle-recurrence-linear-seed/README.md). Jan asked which mathematical constants can be produced by a recurrence, ideally of one function, the way the Babylonian algorithm produces square roots.
**Verification:** [`constants-from-doubling.wl`](constants-from-doubling.wl) prints every number quoted below (`wolframscript -file constants-from-doubling.wl`, about a minute).

## 1. Making the question precise

Without restrictions the answer is "every computable number": any algorithm is a recurrence. The question becomes interesting once the *type* of recurrence is fixed. Three types behave very differently.

**(a) A fixed rational map, iterated to its attracting fixed point.** Example: Babylon/Newton $x\mapsto(x+2/x)/2$ for $\sqrt2$. The limit is always an **algebraic number**, for a one-line reason: a fixed point of $x\mapsto R(x)$ with $R$ rational over $\mathbb Q$ solves the polynomial equation $R(x)-x=0$ (cleared of denominators); the same holds for maps of several variables. Conversely every real algebraic number is such a limit (Newton on its minimal polynomial). So type (a) gives exactly the algebraic numbers: $\pi$, $e$, $\log2$ can never appear.

**(b) A doubling formula $F(2x)=R(F(x))$ with a seed scaled by $2^{-N}$.** This is the type of the session's recurrence. One takes a crude approximation of $F$ near $0$ (the seed, e.g. $\sin t\approx t$) at the tiny argument $t=x/2^N$ and applies the exact doubling formula $N$ times. The map $R$ is still a fixed rational map, but the limit is no longer a fixed point: it is the value of the solution $F$ of the functional equation at $x$, and $F$ is transcendental. Which functions $F$ admit such a formula is classified (Section 2), and the constants of this type are the values of these functions at rational points, together with their zeros and periods.

**(c) Recurrences whose coefficients depend on the index.** Examples: $e=\sum1/k!$, Machin- and Chudnovsky-type series for $\pi$, Apéry's recurrence for $\zeta(3)$. These are the general-purpose tool and reach constants that type (b) does not reach (Section 5).

A borderline case is the arithmetic–geometric mean (AGM): a fixed map, but with a whole line of fixed points (the diagonal $a=b$), so the limit depends on the starting point and can be transcendental. It turns out to be the "halving" direction of the elliptic row of the table below.

## 2. Which functions have a doubling formula

Poincaré (1890) proved that for a rational map $R$ with a fixed point at which $|R'|=\lambda>1$ there is always a meromorphic solution of $F(\lambda x)=R(F(x))$ (the *Poincaré function*); the scaled-seed recurrence of type (b) is exactly the construction of $F$ as a limit. Most Poincaré functions are wild. Ritt (1922) determined the **periodic** ones, i.e. the ones that behave like trigonometric functions: up to changes of variable they come from $e^z$, from $\cos z$, or from elliptic functions (for an integer multiplier such as 2 every elliptic function works; a non-integer multiplier needs complex multiplication). In the language of dynamics (Eremenko–van Strien 2011, Lemma 2, credited to Ritt): the Poincaré function is periodic exactly when $R$ is a power map $z^{\pm d}$, a Chebyshev polynomial $\pm T_n$, or a Lattès map.

Geometrically, each of the three cases is the doubling map of a one-dimensional algebraic group, i.e. of a curve with a group law: the multiplicative group (power maps), the circle (Chebyshev), an elliptic curve (Lattès). Adding the hyperbola $x^2-dy^2=1$, which is the multiplicative group in other coordinates, gives four rows.

## 3. The four curves

All formulas are checked in the script; "bits per level" is the gain per doubling step.

| curve and group law | doubling (pair form; single-function form) | seed at $t=x/2^N$ | what comes out | inverse direction (halving) |
|---|---|---|---|---|
| **line**, multiplicative group | $z\mapsto z^2$ | $1+t$ (1 bit/level), or the Padé/Cayley seed $\frac{1+t/2}{1-t/2}$ (2 bits/level) | $e^x$, $e$ | square roots: $\ln a=\lim2^N(a^{1/2^N}-1)$ (Briggs) |
| **hyperbola** $x^2-dy^2=1$ | $(C,S)\mapsto(1+2S^2,\,2SC)$; from a lattice point: $(x,y)\mapsto(x^2+dy^2,\,2xy)$ | $(1,t)$ | $\cosh x,\ \sinh x$, $e$; from $(3,2)$ on $x^2-2y^2=1$: $\sqrt2$ | – |
| **circle** $s^2+c^2=1$ | $(s,c)\mapsto(2sc,\,1-2s^2)$; $v=\sin^2$: $v\mapsto4v(1-v)$; $c\mapsto2c^2-1$ | $(t,1)$ (2 bits/level) | $\sin x,\cos x$; $\pi$ as a zero | half angles: Archimedes, Viète |
| **lemniscate** $y^2=1-x^4$ | $(s,d)\mapsto\Big(\dfrac{2sd}{1+s^4},\,\dfrac{1-6s^4+s^8}{(1+s^4)^2}\Big)$; $u=\mathrm{sl}^2$: $u\mapsto\dfrac{4u(1-u^2)}{(1+u^2)^2}$ | $(t,1)$ (4 bits/level) | $\mathrm{sl}\,x$; $\varpi$ as a zero | AGM (quadratic) |
| **elliptic curve** $\wp'^2=4\wp^3-g_2\wp-g_3$ | $\wp\mapsto\dfrac{(6\wp^2-g_2/2)^2}{4(4\wp^3-g_2\wp-g_3)}-2\wp$ (Lattès) | $1/t^2+g_2t^2/20+g_3t^4/28$ | $\wp(x)$; the periods | AGM, Landen |

### 3.1 The line: $e$ by squaring, logarithms by square roots

Doubling: $e^{2x}=(e^x)^2$. With the seed $e^t\approx1+t$ this is Euler's $e=\lim(1+1/n)^n$ with $n=2^N$; the error is $-\tfrac e2\,2^{-N}$ (measured: $(\text{error})\cdot2^N=-1.35914$ at $N=30$, against $-e/2=-1.35914$), one bit per squaring. The Padé seed $e^t\approx\frac{1+t/2}{1-t/2}$ gains two bits per squaring: error $\tfrac e{12}4^{-N}$ (measured $0.226523$).

The inverse direction halves instead of doubles: $\ln a=2^N\ln a^{1/2^N}$ and $\ln(1+r)\approx r$, so $\ln a\approx2^N(a^{1/2^N}-1)$, error $\tfrac{(\ln a)^2}2\,2^{-N}$ (measured $0.240227$ for $a=2$). This is how Briggs computed his tables of logarithms (1624): by repeated square roots. The symmetric form $2^{N-1}(a^{1/2^N}-a^{-1/2^N})$ gains two bits per level, error $\tfrac{(\ln a)^3}6\,4^{-N}$ (measured $0.0555041$). Every square root can be taken by Newton's iteration, so the whole computation is rational arithmetic (error $2.29\cdot10^{-7}$ at $N=20$, as predicted).

### 3.2 The hyperbola: square roots at infinity, $e$ at a finite point

On $x^2-2y^2=1$ the same doubling formula serves two purposes.

- From the lattice point $(3,2)$ the doubling $(x,y)\mapsto(x^2+2y^2,\,2xy)$ runs off to infinity along the asymptote, and $x/y\to\sqrt2$. The ratio $r=x/y$ obeys $r\mapsto(r^2+2)/(2r)$, which is **exactly** Newton's iteration for $\sqrt2$ (checked: the ratios coincide with the Newton iterates from $3/2$). Doubly exponential convergence, an algebraic limit: type (a).
- From the seed $(C,S)=(1,t)$ near the vertex, the doubling $(C,S)\mapsto(1+2S^2,\,2SC)$ computes $\cosh x$ and $\sinh x$, and $\cosh1+\sinh1=e$ (error $1.6\cdot10^{-12}$ at $N=20$): type (b).

So one curve gives an algebraic number (a direction at infinity, reached from an exact point) and a transcendental one (a point at a finite parameter, reached from an approximate seed). Same formula, two different questions.

### 3.3 The circle: the session's recurrence

$(s,c)\mapsto(2sc,\,1-2s^2)$ from the seed $(t,1)$ gives $\sin x$, $\cos x$ (the session: error is a pure phase, $\tfrac83x^3/4^N$; the step $1-2s^2$ repairs the amplitude, $\Delta'=4s^2\Delta$). Two single-function versions:

- $v=\sin^2x$ obeys $v\mapsto4v(1-v)$: the logistic map at parameter 4 (Ulam–von Neumann). Seed $v=t^2$, error $1.4\cdot10^{-13}$ at $N=20$, $x=1$.
- $c=\cos x$ obeys $c\mapsto2c^2-1=T_2(c)$, the Chebyshev polynomial. Seed $1-t^2/2$, error $-3.2\cdot10^{-14}$. (Numerically fragile: the session showed that its rounding errors grow like $4^N$.)

**$\pi$ is a zero, not an input.** Iterating $x\mapsto x+\cos x$ converges to $\pi/2$ cubically (for $x=\pi/2+e$ the new error is $e-\sin e\approx e^3/6$), without any division. With the recurrence's $C_m$ in place of $\cos$ the fixed point carries the recurrence's bias $-\tfrac23\pi^3 4^{-m}$; letting the level grow with the step, $m_k=2+3^k$, removes it: $2x_k-\pi=-0.18,\ -2.5\cdot10^{-4},\ -6.2\cdot10^{-13},\ -9.9\cdot10^{-39},\ -4.1\cdot10^{-116}$. No root-finding, no stored $\pi$.

The inverse direction is Archimedes' polygon doubling (and Viète's product): start from the quarter turn $(s,c)=(1,0)$ and halve, $c\mapsto\sqrt{(1+c)/2}$, $s\mapsto s/(2c)$; then $2^{k+1}s_k\to\pi$ with error $-\tfrac{\pi^3}{24}4^{-k}$ (measured $-1.291928$ times $4^{-k}$, against $\pi^3/24=1.291928$).

### 3.4 The lemniscate: the circle's twin

The lemniscatic sine $\mathrm{sl}$ is defined by $\mathrm{sl}'^2=1-\mathrm{sl}^4$, $\mathrm{sl}(0)=0$, just as $\sin$ is defined by $\sin'^2=1-\sin^2$. It is periodic with period $2\varpi$, where
$$\varpi=2\int_0^1\frac{dt}{\sqrt{1-t^4}}=\frac{\Gamma(1/4)^2}{2\sqrt{2\pi}}=\frac{\pi}{\mathrm{AGM}(1,\sqrt2)}=2.62205755429211981046483958989111941368\ldots$$
(the three expressions agree to 30 digits), the **lemniscate constant**, the arc length of half of the lemniscate $r^2=\cos2\theta$. Its doubling formula, together with the one for the derivative, is (checked symbolically from $\mathrm{sl}'^2=1-\mathrm{sl}^4$, and numerically against `JacobiSN[x,-1]`):
$$\mathrm{sl}(2u)=\frac{2\,\mathrm{sl}\,\mathrm{sl}'}{1+\mathrm{sl}^4},\qquad \mathrm{sl}'(2u)=\frac{1-6\,\mathrm{sl}^4+\mathrm{sl}^8}{(1+\mathrm{sl}^4)^2}.$$
This is the exact analogue of $(2sc,\,1-2s^2)$: the new derivative depends on $\mathrm{sl}$ alone, so the step repairs the "amplitude". With $D=\mathrm{sl}'^2-(1-\mathrm{sl}^4)$ the defect of a point off the curve, one step gives exactly
$$D'=\frac{16\,s^4\,D\,(2-2s^4+D)}{(1+s^4)^4}\approx32\,s^4D,$$
even more forgiving than the circle's $4s^2D$. From the seed $(t,1)$ the recurrence converges at **4 bits per level**, twice the circle's rate, because $\mathrm{sl}\,t=t-t^5/10+\dots$ has no cubic term: error $0.340051\cdot16^{-m}$ at $x=1$. The single-function form is the Lattès map $u\mapsto4u(1-u^2)/(1+u^2)^2$ for $u=\mathrm{sl}^2$ (error $8.5\cdot10^{-26}$ at $N=20$).

$\varpi$ is the first positive zero of $\mathrm{sl}$, with $\mathrm{sl}'(\varpi)=-1$ and $\mathrm{sl}''(\varpi)=0$, so $x\mapsto x+\mathrm{sl}\,x$ converges to $\varpi$ cubically, exactly like $x+\sin x\to\pi$. With the recurrence and growing level $m_k=2+3^k$: $x_k-\varpi=-5.9\cdot10^{-5},\ -4.2\cdot10^{-12},\ -9.0\cdot10^{-34},\ -8.5\cdot10^{-99},\ -7.3\cdot10^{-294}$; at a fixed level the bias is $-74.364\cdot16^{-m}$.

The halving direction is Gauss's AGM, $a\mapsto\frac{a+b}2$, $b\mapsto\sqrt{ab}$, which converges quadratically; $1/\mathrm{AGM}(1,\sqrt2)=\varpi/\pi=0.83462684167407318628$ (Gauss's constant). The Gauss–Legendre (Brent–Salamin) algorithm turns the AGM into an algorithm for $\pi$ itself: correct digits $3,\ 8,\ 19,\ 40,\ 84$ after $1,\dots,5$ steps. This is the elliptic counterpart of Archimedes' halving, but quadratically convergent.

### 3.5 General elliptic curves: Lattès maps

For the Weierstrass function $\wp$ with invariants $g_2,g_3$ the duplication formula $\wp(2z)=\big(\wp''/(2\wp')\big)^2-2\wp$, with $\wp''=6\wp^2-g_2/2$ and $\wp'^2=4\wp^3-g_2\wp-g_3$, is a single rational map of degree 4 (the table's last row; checked at two points of two curves). The seed is the Laurent expansion $1/t^2+g_2t^2/20+g_3t^4/28$, and 20 doublings reproduce $\wp(0.9)$ to $4\cdot10^{-16}$. The lemniscate is the special case $g_2=4$, $g_3=0$: $\mathrm{sl}^2=1/\wp(z;4,0)$, and the real half-period is $\varpi/2$. For the equianharmonic curve $g_2=0$, $g_3=1$ the real half-period is $1.52995403705719287491\ldots=\Gamma(1/3)^3/(4\pi)$ (the factor $1/4$ identified numerically to 60 digits). That periods of curves with complex multiplication are products of $\Gamma$-values at rational arguments is the Chowla–Selberg formula.

## 4. Doubling computes values, the constants are periods

A pattern runs through the table. The doubling direction computes a *function*: $e^x$, $\sin x$, $\mathrm{sl}\,x$, $\wp(x)$. The constants that are not just values, namely $\log a$, $\pi$ and $\varpi$, come out either from the halving direction (Briggs, Archimedes, AGM) or as zeros of the function (Section 3.3, 3.4). In the sense of Kontsevich and Zagier (2001) these are **periods**: integrals of algebraic functions over domains given by polynomial inequalities with rational coefficients ($\log a=\int_1^a dt/t$, $\pi=\int_{x^2+y^2\le1}dx\,dy$, $\varpi=2\int_0^1dt/\sqrt{1-t^4}$). Each row of the table is "a curve with a group law, and its periods". The value $e=\exp(1)$ is the exception: it is a value of the function, not a period, and is conjectured not to be a period at all.

## 5. What this family does not reach

- $\zeta(3)$ is a period, but no function with a doubling formula is known to produce it. Its standard recurrence is Apéry's, of type (c): $(n+1)^3u_{n+1}=(34n^3+51n^2+27n+5)u_n-n^3u_{n-1}$ with $u_0=1,u_1=5$ (integers $1,5,73,1445,33001,\dots$) and the same recurrence for $v_n$ with $v_0=0,v_1=6$; then $v_n/u_n\to\zeta(3)$ with error $c_n(\sqrt2-1)^{8n}$, $c_n=-3.2,\,-3.4,\,-3.5$ (measured $-1.6\cdot10^{-15},\ -8.2\cdot10^{-31},\ -2.0\cdot10^{-61}$ at $n=5,10,20$).
- Euler's $\gamma$ and Catalan's constant: I know of no doubling formula for them; they are computed by series of type (c). For $\gamma$ it is not even known whether it is a period.
- The general fast algorithms (binary splitting of hypergeometric series such as Chudnovsky's) are of type (c) and work for $\pi$, $e$, $\zeta(3)$ and many more, at a cost of about $O(M(n)\log^2n)$ bit operations for $n$ bits.

## 6. Self-adversarial check

- **Nothing in the table is new.** The rows are Euler and Briggs (line), Pell and Newton (hyperbola), the double-angle formula, Archimedes and Viète (circle), Fagnano's doubling of the lemniscate arc and Gauss's AGM (lemniscate), Weierstrass and Lattès (elliptic curves); the classification is Ritt's. What is specific to this note is only the arrangement by the curve on which one doubles, and the observation that the session's single-function recurrence has an exact lemniscatic twin with the same self-healing step and twice the rate.
- **"One function" is a matter of coordinates.** The single-function forms ($4v(1-v)$, $2c^2-1$, the Lattès maps) carry squares or other even functions of the quantity of interest; the sign (which branch) is lost and has to be recovered separately. The pair forms are the practical ones.
- **Rates.** Type (b) recurrences gain a fixed number of bits per level (1, 2 or 4 here; more with a better seed). The halving direction with the AGM gains a factor 2 in digits per step. For many digits the AGM and binary splitting are far faster than any recurrence of the session's kind.

## References

- H. Poincaré, "Sur une classe nouvelle de transcendantes uniformes", *J. Math. Pures Appl.* (4) 6 (1890) 313–365. — Existence of meromorphic solutions of $F(\lambda z)=R(F(z))$ at a repelling fixed point: the general theory behind every doubling formula.
- J. F. Ritt, "Periodic functions with a multiplication theorem", *Trans. Amer. Math. Soc.* 23 (1922) 16–25, doi:10.1090/S0002-9947-1922-1501186-3. — Determines all periodic functions with $F(mz)$ rational in $F(z)$: exponential, trigonometric, elliptic.
- S. Lattès, "Sur l'itération des substitutions rationnelles et les fonctions de Poincaré", *C. R. Acad. Sci. Paris* 166 (1918) 26–28. — The rational maps coming from multiplication on an elliptic curve, whose Poincaré functions are elliptic.
- J. Milnor, "On Lattès maps", in *Dynamics on the Riemann Sphere* (P. G. Hjorth, C. L. Petersen, eds.), EMS 2006, 9–43, arXiv:math/0402147. — Modern account of Lattès maps, treating power, Chebyshev and Lattès maps together as quotients of affine maps.
- A. Eremenko, S. van Strien, "Rational maps with real multipliers", *Trans. Amer. Math. Soc.* 363 (2011) 6453–6463, doi:10.1090/S0002-9947-2011-05308-0, arXiv:0810.2260. — Lemma 2 restates Ritt: the Poincaré function is periodic iff the map is a power map, $\pm$Chebyshev, or Lattès.
- H. Briggs, *Arithmetica logarithmica*, London 1624. — Tables of common logarithms computed partly by repeated square roots; modern reconstruction by D. Roegel (LOCOMAT project).
- F. Viète, *Variorum de rebus mathematicis responsorum liber VIII*, Tours 1593, ch. XVIII. — The first infinite product, $2/\pi=\prod\cos(\pi/2^{n+1})$, from inscribed polygons, i.e. repeated half angles.
- E. Salamin, "Computation of $\pi$ using arithmetic-geometric mean", *Math. Comp.* 30 (1976) 565–570, doi:10.1090/S0025-5718-1976-0404124-9. — The Gauss–Legendre algorithm: the AGM and Legendre's relation give $\pi$ with digits doubling per step.
- R. P. Brent, "Fast multiple-precision evaluation of elementary functions", *J. ACM* 23 (1976) 242–251, doi:10.1145/321941.321944. — Elementary functions and constants to $n$ bits in $O(M(n)\log n)$ via the AGM; independently of Salamin, the same $\pi$ algorithm.
- J. M. Borwein, P. B. Borwein, *Pi and the AGM*, Wiley 1987. — The monograph on the AGM, elliptic integrals, theta functions and fast algorithms for $\pi$ and elementary functions.
- D. A. Cox, "The arithmetic-geometric mean of Gauss", *L'Enseignement Math.* (2) 30 (1984) 275–330. — History and theory of the AGM, including its connection with the lemniscate.
- R. P. Brent, P. Zimmermann, *Modern Computer Arithmetic*, Cambridge University Press 2010, arXiv:1004.4710. — Chapter 4, §4.3 "Argument reduction" (repeated use of a doubling formula, loss of precision, guard digits, doubling versus tripling) and §4.8 "Arithmetic-geometric mean": how this is done in practice in multiple-precision libraries.
- M. Kontsevich, D. Zagier, "Periods", in *Mathematics Unlimited — 2001 and Beyond*, Springer 2001, 771–808. — Defines periods, conjectures how their integral representations are related, and discusses $\pi$, $\log2$, $\zeta(3)$, $\Gamma$-values and $e$.
- S. Chowla, A. Selberg, "On Epstein's zeta-function", *J. reine angew. Math.* 227 (1967) 86–110. — Periods of elliptic curves with complex multiplication as products of $\Gamma$-values at rational arguments.
- R. Apéry, "Irrationalité de $\zeta2$ et $\zeta3$", *Astérisque* 61 (1979) 11–13. — The announcement of the irrationality proof, built on the recurrence above.
- A. van der Poorten, "A proof that Euler missed … Apéry's proof of the irrationality of $\zeta(3)$. An informal report", *Math. Intelligencer* 1 (1979) 195–203. — Readable reconstruction of Apéry's proof, with the recurrence and its growth rates.
- D. V. Chudnovsky, G. V. Chudnovsky, "Approximations and complex multiplication according to Ramanujan", in *Ramanujan Revisited*, Academic Press 1988, 375–472. — Origin of the $1/\pi$ series with $640320^{3k+3/2}$, a type (c) recurrence built on complex multiplication.
- W. Jones, *Synopsis Palmariorum Matheseos*, London 1706, pp. 243 and 263. — Machin's 100 digits of $\pi$ and his series (printed as a series, not in arctangent form); the first use of the symbol $\pi$.
