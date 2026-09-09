(* 09_revision_checks.wl  (session 2026-09-09-spitzer-column-formula)

   Numerical checks of the four places in the revised paper where the mathematics was
   written fresh (Jan's review question):
   (b) algebraicity of Bizley's Phi via Banderier-Flajolet excursions: kernel method for
       steps {+3, -2} (slope 3/2), E(z) = -u1 u2 / z, series must give Phi_k = 1,2,23,377,...
       and E(1/2) must equal sigma/sigma^-(3/2) with minimal polynomial x^6+2x^5+16x^3+32x-64;
   (c) Theorem [Exact jump]: eps(p/q) = J/(b C^-) - 1 >= 0 and eps/(Sqrt[q] mu^q) bounded;
   (d) Theorem [Left limit]: terms of the two series agree for n < 1/(q eps) and the actual
       difference sigma~ - sigma(p/q - eps) obeys mu_eps^N/(N(1-mu_eps)), N = Ceiling[1/(q eps)];
       Theorem [Right flatness]: sigma(p/q+eps) - sigma(p/q) <= mu^N/(N(1-mu)).
*)
wp = 40;
cdf[n_, m_] := If[m < 0, 0, BetaRegularized[1/2, n, m + 1]];
tailGT[n_, a_] := 1 - cdf[n, Floor[a n]];
tailGE[n_, a_] := 1 - cdf[n, Ceiling[a n] - 1];
mu[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);
nmaxFor[a_, digits_] := Ceiling[(digits + 2) Log[10]/(-Log[N[mu[a], 20]])];
sigma[a_] := Exp[-Sum[N[tailGT[n, a], wp]/n, {n, 1, nmaxFor[a, 30]}]];
sigmaMinus[a_] := Exp[-Sum[N[tailGE[n, a], wp]/n, {n, 1, nmaxFor[a, 30]}]];
ballot[p_, q_] := (p + q - 1)!/(p! q!) 2^-(p + q);

Print["===== (b) kernel method, slope 3/2: steps +3 (right), -2 (up) ====="];
(* kernel 1 - z (u^3 + u^-2) = 0  <=>  z u^5 - u^2 + z = 0 ; two small roots u1,u2 -> 0 *)
ser = Normal[Series[u /. {}, {z, 0, 0}]]; (* placeholder to keep variable u symbolic *)
kernelPoly = z u^5 - u^2 + z;
(* small roots as Puiseux/series: solve u^2 = z(1 + u^5) iteratively *)
smallRoots = Module[{v = Sqrt[z], w = -Sqrt[z], k},
  Do[v = Sqrt[z (1 + v^5)]; w = -Sqrt[z (1 + w^5)], {k, 12}];
  {v, w}];
E0 = Series[-(smallRoots[[1]] smallRoots[[2]])/z, {z, 0, 26}];
Print["E(z) = ", Normal[E0]];
Print["Bizley Phi_k (paths (0,0)->(2k,3k) weakly below y=3x/2): 1, 2, 23, 377, 7229, ...  (script 07)"];
(* exact evaluation at z = 1/2 via the two small roots of z u^5 - u^2 + z at z = 1/2 *)
roots12 = u /. NSolve[(kernelPoly /. z -> 1/2) == 0, u, WorkingPrecision -> 40];
small12 = Select[roots12, Abs[#] < 1 &];
Print["roots at z=1/2 with |u|<1: ", N[small12, 15], "   (expect exactly 2)"];
E12 = -Times @@ small12/(1/2);
Print["E(1/2) = ", N[E12, 30], "   vs sigma/sigma^-(3/2) = ", N[sigma[3/2]/sigmaMinus[3/2], 30]];
(* algebraic: minimal polynomial of E(1/2) from the exact product of the two small roots *)
Print["MinimalPolynomial[E(1/2)]: ", MinimalPolynomial[RootReduce[-2 Times @@ (u /. Select[Solve[(kernelPoly /. z -> 1/2) == 0, u], Abs[N[u /. #]] < 1 &])], x]];

Print["===== (c) eps(p/q) = J/(b C^-) - 1 along convergents of phi and sqrt2 ====="];
Do[
  With[{p = Numerator[r], q = Denominator[r]},
    Module[{s, sm, J, eps, m},
      s = sigma[r]; sm = sigmaMinus[r]; J = (s - sm)/2; m = N[mu[r], 20];
      eps = J/(ballot[p, q] sm/2) - 1;
      Print["  ", r, ":  eps = ", N[eps, 8], "   eps/(Sqrt[q] mu^q) = ", N[eps/(Sqrt[q] m^q), 6],
        "   eps/(mu^q/2^(3/2)) = ", N[eps/(m^q/2^(3/2)), 6]]]],
  {r, {3/2, 5/3, 8/5, 13/8, 21/13, 34/21, 55/34, 7/5, 17/12, 41/29, 99/70}}];

Print["===== (d) Theorem [Left limit] and [Right flatness] bounds ====="];
Do[
  With[{p = Numerator[r], q = Denominator[r]},
    Do[
      Module[{eps = 1/(q K), b, Nn, mueps, muq, sL, sR, s0, sm, firstDiff, boundL, boundR},
        b = r - eps; Nn = Ceiling[1/(q eps)];
        mueps = N[mu[b], 20]; muq = N[mu[r], 20];
        firstDiff = SelectFirst[Range[1, 3 Nn], Floor[b #] != Ceiling[r #] - 1 &];
        sm = sigmaMinus[r]; sL = sigma[b]; s0 = sigma[r]; sR = sigma[r + eps];
        boundL = mueps^Nn/(Nn (1 - mueps)); boundR = muq^Nn/(Nn (1 - muq));
        Print["  ", r, "  eps=1/(q*", K, ")  N=", Nn, "  first n with differing left terms: ", firstDiff,
          "   sigma~ - sigma(r-eps) = ", N[sm - sL, 6], "  bound ", N[boundL, 6],
          "   sigma(r+eps) - sigma(r) = ", N[sR - s0, 6], "  bound ", N[boundR, 6]]],
      {K, {10, 20, 40}}]],
  {r, {3/2, 2, 5/3}}];
