(* 06_ratio_minpolys.wl  (session 2026-09-09-spitzer-column-formula)

   Minimal polynomials of the jump ratio  R(p/q) = sigma/sigma^-(p/q) = Exp[Lambda(p/q)],
     Lambda = Sum_{m>=1} Binomial[m(p+q), mp]/(m(p+q)) 2^-m(p+q),
   for a range of slopes, by high-precision evaluation + RootApproximant (LLL), with a
   residual check at higher precision.  Also the normalized y = R/2 (y = rho_k at integers).

   Question (Jan): do these polynomials carry structure worth a remark, or are they just numbers?
   Things to look at: degree vs (p,q); sparsity; palindromy; comparison with the degree of C(p/q)
   where known (3/2: deg 6 for both C and R).  Exact cross-check exists only for 3/2 (script 05).
*)
wp = 220;  (* working digits; RootApproximant uses the first idDigits, residual checked with all *)
idDigits = 150;
lambdaTerm[p_, q_, m_] := Exp[LogGamma[m (p + q) + 1] - LogGamma[m p + 1] - LogGamma[m q + 1] - m (p + q) Log[2]]/(m (p + q));
lambda[p_, q_] := Module[{s = 0, m = 1, t},
  While[True,
    t = N[lambdaTerm[p, q, m], wp];
    s += t;
    If[t < 10^-(wp + 5), Break[]];
    m++];
  {s, m}];

slopes = {2, 3, 4, 3/2, 5/2, 7/2, 4/3, 5/3, 7/3, 8/3, 5/4, 7/4, 9/4, 7/5, 8/5, 9/5};
Do[
  With[{p = Numerator[r], q = Denominator[r]},
    Module[{lam, terms, R, poly, resid, polyY, degs},
      {lam, terms} = lambda[p, q];
      R = Exp[lam];
      poly = MinimalPolynomial[RootApproximant[N[R, idDigits], 24], x];
      resid = N[Abs[poly /. x -> R], 10];
      polyY = Expand[poly /. x -> 2 y];
      polyY = polyY/PolynomialGCD @@ CoefficientList[polyY, y];
      Print["p/q = ", r, "  (p+q = ", p + q, ", terms ", terms, ")  R = ", N[R, 25]];
      Print["   deg ", Exponent[poly, x], "   minpoly(R): ", poly];
      Print["   minpoly(y=R/2): ", polyY, "   residual ", resid,
        "   palindromic? ", Reverse[CoefficientList[poly, x]] === CoefficientList[poly, x],
        "   factors: ", Factor[poly]]]],
  {r, slopes}];
