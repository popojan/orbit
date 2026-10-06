# Orbit Period Mod q and Wagstaff Divisibility

**Date:** 2026-04-06
**Status:** ✅ PROVEN (symbolic identity + numerical verification)
**Depends on:** [wagstaff-mersenne-connection.md](wagstaff-mersenne-connection.md), [finite-field-orbits.md](finite-field-orbits.md)

## Setup

The prime-period seed $o_p = 1/(\lambda^2 - 2\lambda\cos(\pi/p) + 1)$ has transfer matrix
$N$ which factors as:

$$N = \lambda\,M, \qquad M = \begin{pmatrix} 2c & -1 \\ 1 & 0 \end{pmatrix}, \quad c = \cos(\pi/p)$$

with $\det M = 1$ (so $M \in \mathrm{SL}_2(\mathbb{Z}[\cos(\pi/p)])$) and $\det N = \lambda^2$.

The matrix power $M^k$ is built from Chebyshev $U$:

$$M^k = \begin{pmatrix} U_k(c) & -U_{k-1}(c) \\ U_{k-1}(c) & -U_{k-2}(c) \end{pmatrix}$$

## The Half-Period Negation Identity

> **Theorem.** For any odd prime $p$, with $c = \cos(\pi/p)$:
>
> $$M^p = -I$$
>
> This is an exact identity in $\mathrm{SL}_2(\mathbb{Z}[\cos(\pi/p)])$.

**Proof.** Evaluate $U_n(\cos\theta) = \sin((n{+}1)\theta)/\sin\theta$ at $\theta = \pi/p$:

$$U_{p-1}(c) = \frac{\sin(p\pi/p)}{\sin(\pi/p)} = \frac{\sin\pi}{\sin(\pi/p)} = 0$$

$$U_p(c) = \frac{\sin((p{+}1)\pi/p)}{\sin(\pi/p)} = \frac{\sin(\pi + \pi/p)}{\sin(\pi/p)} = \frac{-\sin(\pi/p)}{\sin(\pi/p)} = -1$$

$$U_{p-2}(c) = \frac{\sin((p{-}1)\pi/p)}{\sin(\pi/p)} = \frac{\sin(\pi - \pi/p)}{\sin(\pi/p)} = \frac{\sin(\pi/p)}{\sin(\pi/p)} = 1$$

Substituting:

$$M^p = \begin{pmatrix} -1 & 0 \\ 0 & -1 \end{pmatrix} = -I \qquad\square$$

**Verified** computationally for $p = 3, 5, 7, 11, 13$.

### Consequences

1. $M^{2p} = (-I)^2 = I$, so $M$ has order dividing $2p$.

2. The order is **exactly** $2p$ for $\mathrm{char} \neq 2$: the only divisors of $2p$
   (for $p$ odd prime) are $1, 2, p, 2p$. Orders 1 and 2 require the off-diagonal
   $U_{k-1}(c) \equiv 0$, which forces $1 \equiv 0$ or $2c \equiv 0$ — impossible
   for $\mathrm{char} \neq 2$. Order $p$ requires $M^p = I$, but $M^p = -I \neq I$.

3. $M^k$ is a **scalar matrix** if and only if $p \mid k$, and then $M^{mp} = (-1)^m I$.

## The Full Transfer Matrix Mod q

For the unnormalized matrix $N = \lambda M$:

$$N^p = \lambda^p M^p = -\lambda^p\,I$$

This is again an exact identity. Reducing modulo a prime $q$ (coprime to $\lambda$):

$$N^p \equiv -\lambda^p\,I \pmod{q}$$

### Period formula

The order of $N$ modulo $q$ is the smallest $k$ with $N^k \equiv I$.

Since $N^k = \lambda^k M^k$ and $M^k$ is scalar only when $p \mid k$:

$$N^{mp} = \lambda^{mp}\,(-1)^m\,I = (-\lambda^p)^m\,I$$

So $N^{mp} \equiv I \pmod{q}$ iff $(-\lambda^p)^m \equiv 1 \pmod{q}$.

The smallest such $m$ is $\mathrm{ord}_q(-\lambda^p)$. Therefore:

$$\boxed{\mathrm{ord}(N \bmod q) = p \cdot \mathrm{ord}_q(-\lambda^p)}$$

## Wagstaff Divisibility as Period Halving

Recall from [wagstaff-mersenne-connection.md](wagstaff-mersenne-connection.md) that the
Wagstaff number is:

$$W_p = \frac{\lambda^p + 1}{\lambda + 1} = \Phi_{2p}(\lambda)$$

A prime $q$ divides $W_p$ if and only if $\lambda^p \equiv -1 \pmod{q}$
(for $q \nmid \lambda + 1$), which is equivalent to $-\lambda^p \equiv 1$,
i.e., $\mathrm{ord}_q(-\lambda^p) = 1$.

> **Theorem.** For odd prime $p$, prime $q \nmid \lambda(\lambda+1)$, and $q \neq 2$:
>
> $$q \mid W_p \quad\Longleftrightarrow\quad \mathrm{ord}(N \bmod q) = p$$
>
> The orbit period **halves** from the generic $2p$ to exactly $p$
> if and only if $q$ divides the Wagstaff number.

**Proof.** Direct from the period formula:

$$\mathrm{ord}(N \bmod q) = p \cdot \underbrace{\mathrm{ord}_q(-\lambda^p)}_{= 1 \iff q \mid W_p} \qquad\square$$

### The three regimes

| $\mathrm{ord}_q(-\lambda^p)$ | Orbit period | Condition on $q$ |
|---|---|---|
| $1$ | $p$ (halved) | $q \mid W_p = (\lambda^p{+}1)/(\lambda{+}1)$ — **Wagstaff divisor** |
| $2$ | $2p$ (full) | $\lambda^{2p} \equiv 1$ but $\lambda^p \not\equiv -1$; relates to Mersenne side |
| $d > 2$ | $pd$ | $q$ unrelated to both families |

## Numerical Verification ($\lambda = 2$)

### $p = 7$: $W_7 = (2^7+1)/3 = 43$ (prime)

| $q$ | $-2^7 \bmod q$ | $\mathrm{ord}_q(-2^7)$ | Period | Divides $W_7$? |
|-----|----------------|------------------------|--------|----------------|
| 43 | 1 | 1 | 7 | ✅ |
| 47 | 13 | 46 | 322 | ❌ |

### $p = 29$: $W_{29} = (2^{29}+1)/3 = 178956971 = 59 \times 3033169$

| $q$ | $-2^{29} \bmod q$ | $\mathrm{ord}_q(-2^{29})$ | Period | Divides $W_{29}$? |
|-----|-------------------|---------------------------|--------|--------------------|
| 59 | 1 | 1 | 29 | ✅ |
| 3033169 | 1 | 1 | 29 | ✅ |
| 61 | 31 | 60 | 1740 | ❌ |

## Connection to the Boundary

At $o = 1$ (the naturals), $c = 1$ and the matrix $M$ becomes:

$$M_{\mathrm{nat}} = \begin{pmatrix} 2 & -1 \\ 1 & 0 \end{pmatrix}, \qquad
M_{\mathrm{nat}}^k = \begin{pmatrix} k{+}1 & -k \\ k & 1{-}k \end{pmatrix}$$

Here $M^p = \begin{pmatrix} p{+}1 & -p \\ p & 1{-}p \end{pmatrix} \neq -I$. The
half-period negation **breaks** at the boundary: it requires $\sin(p\pi/p) = 0$
(which holds for algebraic $c = \cos(\pi/p)$) but the boundary has $c = 1$, giving
$U_{p-1}(1) = p \neq 0$.

Instead, the naturals have $M_{\mathrm{nat}}^k \equiv I \pmod{p}$ iff $p \mid k$
(unipotent structure, order exactly $p$). The period $p$ at the boundary comes from
**nilpotence** ($M - I$ is nilpotent mod $p$), not from Wagstaff divisibility
($N^p \equiv I$ because $-\lambda^p \equiv 1$).

Two fundamentally different mechanisms produce period $p$:

| Stratum | Mechanism | Period $p$ because... |
|---|---|---|
| **Parabolic** ($c = 1$, naturals) | $(M - I)^2 \equiv 0 \pmod{p}$ | unipotent: $p$-th power kills nilpotent part |
| **Elliptic** ($c = \cos\pi/p$, prime-period seed) | $M^p = -I$, $-\lambda^p \equiv 1 \pmod{q}$ | half-period negation + Wagstaff divisibility |

## Honest Assessment

The equivalence $q \mid W_p \Leftrightarrow \mathrm{ord}_q(-\lambda^p) = 1$ is
essentially definitional. The orbit language reformulates it as "period halving"
but does not provide a computational shortcut for Wagstaff primality or factorization.

**What is new:** The identity $M^p = -I$ and the resulting period formula
$\mathrm{ord}(N \bmod q) = p \cdot \mathrm{ord}_q(-\lambda^p)$ give a clean
geometric interpretation: the orbit generically has period $2p$, and Wagstaff
divisors are exactly the primes where this period collapses by a factor of 2.

**What is NOT new:** The underlying arithmetic ($2^p \equiv -1 \pmod{q}$) is
standard. The matrix formulation does not (yet) suggest new attacks on Wagstaff
primality.

**Open direction:** The two mechanisms for period $p$ (parabolic vs elliptic)
hint at a deeper connection. Can the degeneration $c \to 1$ (prime-period seeds
approaching the naturals) be used to transfer information between the two strata?
