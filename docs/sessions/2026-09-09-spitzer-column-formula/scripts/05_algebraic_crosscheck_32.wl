(* 05_algebraic_crosscheck_32.wl  (session 2026-09-09-spitzer-column-formula)

   Rigorous cross-check of the numerically identified minimal polynomial of the jump ratio
     sigma/sigma^-(3/2) = C(3/2)/C^-(3/2)   (script 03: x^6 + 2x^5 + 16x^3 + 32x - 64)
   against the paper's exact algebraic numbers:
     C(3/2):  x^6 - 10x^5 + 39x^4 - 69x^3 + 39x^2 - 10x + 1 = 0          (paper eq. C32-poly)
     J(3/2):  64x^6 - 896x^5 + 4336x^4 - 7688x^3 + 2100x^2 - 528x + 13 = 0 (paper, Sec. jumps)
   C^-(3/2) = C(3/2) - J(3/2), and RootReduce gives the exact minimal polynomial of C/(C - J).

   Also checks the paper's "palindromic" remark: a self-reciprocal polynomial pairs roots x <-> 1/x,
   not x <-> 1 - x.  Test whether 1 - C and 1/C are roots of the C(3/2) polynomial.
*)
pC = x^6 - 10 x^5 + 39 x^4 - 69 x^3 + 39 x^2 - 10 x + 1;
pJ = 64 x^6 - 896 x^5 + 4336 x^4 - 7688 x^3 + 2100 x^2 - 528 x + 13;
C32 = Root[pC /. x -> #, 1]; (* smallest real root: 0.2518... *)
Print["C(3/2) root chosen: ", N[C32, 20]];
J32 = Root[pJ /. x -> #, 1];
Print["J(3/2) root chosen: ", N[J32, 20]];
ratioExact = RootReduce[C32/(C32 - J32)];
Print["sigma/sigma^-(3/2) exact: ", ratioExact, "   = ", N[ratioExact, 30]];
Print["MinimalPolynomial: ", MinimalPolynomial[ratioExact, x]];
Print["matches script 03 polynomial x^6 + 2x^5 + 16x^3 + 32x - 64 ? ",
  MinimalPolynomial[ratioExact, x] === x^6 + 2 x^5 + 16 x^3 + 32 x - 64];
Print["C^-(3/2) exact minimal polynomial: ", MinimalPolynomial[RootReduce[C32 - J32], x],
  "   value ", N[C32 - J32, 20]];

Print["palindromic remark check: pC(1 - C) == 0 ? ", RootReduce[pC /. x -> 1 - C32] === 0,
  "    pC(1/C) == 0 ? ", RootReduce[pC /. x -> 1/C32] === 0];
Print["all roots of pC: ", N[x /. NSolve[pC == 0, x], 10]];
