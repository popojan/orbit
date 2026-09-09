(* 01_outside_view.wl — tests H1..H5, H7 of the session README.
   Run: wolframscript -file docs/sessions/2026-09-09-c-alpha-map-outside-view/scripts/01_outside_view.wl *)

PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];

mu[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);
negBinCDF[n_, m_, wp_] := If[m < 0, 0, BetaRegularized[N[1/2, wp], n, m + 1]];   (* P(S_n <= m) *)
termsFor[r_, digits_] := Max[1, Ceiling[(digits + 2) Log[10]/(-Log[N[r, 20]])]];

Print["=== H1: reflection identity  C(a) = exp(-Sum P(S_n < n/a)/n),  C^-(a) = exp(-Sum P(S_n <= n/a)/n) ==="];
reflected[a_, strict_, wp_] := Module[{nmax = termsFor[mu[a]^(1/a), wp]},
  Exp[-Sum[N[negBinCDF[n, If[strict, Floor[n/a], Ceiling[n/a] - 1], wp], wp]/n, {n, 1, nmax}]]];
Do[
  With[{c = BeattyBarrierConstant[a, WorkingPrecision -> 25],
        cm = BeattyBarrierConstant[a, WorkingPrecision -> 25, "Barrier" -> "Strict"],
        r = reflected[a, False, 25], rm = reflected[a, True, 25]},
    Print[a, "  C=", N[c, 12], "  refl=", N[r, 12], "  diff=", N[c - r, 3],
      "   C^-=", N[cm, 12], "  refl^-=", N[rm, 12], "  diff=", N[cm - rm, 3]]],
  {a, {3/2, 2, 3, 5/3, Sqrt[2], GoldenRatio, Pi}}];

Print[""];
Print["=== H1 (simulation): sup S_n/n  vs  sup n/(1+S_n),  atoms vs 2J ==="];
SeedRandom[20260909];
samples = 100000; horizon = 200;
g = RandomVariate[GeometricDistribution[1/2], {samples, horizon}];
s = Accumulate /@ g;
ns = Range[horizon];
supA = Map[Max[#/ns] &, s];               (* sup_n S_n/n, exact rationals *)
supB = Map[Max[ns/(1 + #)] &, s];         (* sup_n n/(1+S_n) *)
atoms = {2, 3, 3/2, 4, 4/3, 5/3, 8/5, 5/2};
Do[
  With[{fa = Count[supA, r]/samples, fb = Count[supB, r]/samples,
        j2 = 2 BeattyBarrierJump[r, WorkingPrecision -> 10]},
    Print[r, "  supS/n: ", N[fa, 4], "  sup n/(1+S): ", N[fb, 4], "  2J=", N[j2, 4],
      "  se=", N[Sqrt[j2 (1 - j2)/samples], 2]]],
  {r, atoms}];

Print[""];
Print["=== H2: Euler product over rationals  2C(a) = Prod_{r>a} Phi_r(2^-(p+q))^-1 ==="];
lambdaRay[p_, q_, tol_] := Module[{sum = 0, m = 1, term},
  While[True,
    term = Binomial[m (p + q), m p]/(m (p + q) 2^(m (p + q)));
    sum += term; m++;
    If[term < tol, Break[]]];
  sum];
eulerSum[a_, qmax_, pmax_, tol_, includeEq_] := Sum[
  Sum[If[GCD[p, q] == 1 && (p/q > a || (includeEq && p/q == a)), lambdaRay[p, q, tol], 0],
    {p, Floor[a q], pmax}],
  {q, 1, qmax}];
Do[
  With[{lam = -Log[2 BeattyBarrierConstant[a, WorkingPrecision -> 30]],
        lamm = -Log[2 BeattyBarrierConstant[a, WorkingPrecision -> 30, "Barrier" -> "Strict"]],
        es = eulerSum[a, qmax, 260, 10^-40, False], esm = eulerSum[a, qmax, 260, 10^-40, True],
        tail = N[mu[a]^(qmax + 1)/((qmax + 1) (1 - mu[a])), 3]},
    Print[a, "  Q=", qmax, "  Lambda=", N[lam, 15], "  raySum=", N[es, 15], "  diff=", N[lam - es, 3],
      "  tailBound=", tail];
    Print["     Lambda^-=", N[lamm, 15], "  raySum[a,inf)=", N[esm, 15], "  diff=", N[lamm - esm, 3]]],
  {{a, qmax}, {{3, 60}, {5/2, 100}}}];

Print[""];
Print["=== H3: jump ratio y = C/(2C^-) = Phi(2^-(p+q))/2 = |t_1...t_q|^(1/q); minimal polynomial, unit? ==="];
masterPoly[p_, q_] := Cancel[(t^(p + q) - (2 t - 1)^q)/(t - 1)];
subUnitRoots[p_, q_, wp_] := Select[t /. NSolve[masterPoly[p, q] == 0, t, WorkingPrecision -> wp], Abs[#] < 1 &];
Do[
  Module[{p = Numerator[r], q = Denominator[r], sub, prod, y1, y2, y3, poly, dmax},
    sub = subUnitRoots[p, q, 260];
    prod = Times @@ sub;
    y1 = Abs[prod]^(1/q);
    y2 = BizleyGeneratingFunction[r, 2^-(p + q), WorkingPrecision -> 40]/2;
    y3 = BeattyBarrierConstant[r, WorkingPrecision -> 30]/(2 BeattyBarrierConstant[r, WorkingPrecision -> 30, "Barrier" -> "Strict"]);
    dmax = Binomial[p + q - 1, q];
    poly = RootApproximant[N[y1, 250], Min[dmax, 40]];
    poly = If[Head[poly] === Root, MinimalPolynomial[poly, x], Null];
    Print[r, "  #sub=", Length[sub], "  prod=", N[prod, 12], "  y=|prod|^(1/q)=", N[y1, 20],
      "  Bizley/2=", N[y2, 20], "  C/(2C^-)=", N[y3, 20]];
    Print["     |y1-y2|=", N[Abs[y1 - y2], 3], "  |y1-y3|=", N[Abs[y1 - y3], 3],
      "  minpoly(y)=", poly, "  const=", If[poly =!= Null, poly /. x -> 0, "?"],
      "  deg=", If[poly =!= Null, Exponent[poly, x], "?"], "  residual=", If[poly =!= Null, N[Abs[poly /. x -> y1], 3], "?"]]],
  {r, {2, 3, 3/2, 5/2, 4/3, 5/3, 7/3, 5/4, 7/4, 7/5, 8/5}}];

Print[""];
Print["--- exact check at 3/2: MinimalPolynomial[Sqrt[t1 t2]] with t1,t2 the sub-unit roots of t^4+t^3+t^2-3t+1 ---"];
f32 = t^4 + t^3 + t^2 - 3 t + 1;
Print["roots: ", N[Table[Root[f32, i], {i, 4}], 8]];
Print["minpoly of Sqrt[t1 t2]: ", MinimalPolynomial[Sqrt[Root[f32, 1] Root[f32, 2]], x]];
Print["paper's Bizley polynomial: ", x^6 + x^5 + 2 x^3 + x - 1];

Print[""];
Print["=== H4/H5: minimal polynomial of C(p/q) from the boundary system at 600 digits; palindromic? norm? ==="];
riseSeq[p_, q_] := Table[Floor[p (j + 1)/q] - Floor[p j/q], {j, 0, q - 1}];
ampl[ti_, rs_, j_] := Product[(2 ti - 1)/ti^(rs[[m + 1]] + 1), {m, 0, j - 1}];
cExact[p_, q_, strict_, wp_] := Module[{sub, rs, A, mat, c, s0, j0, rho},
  sub = subUnitRoots[p, q, wp];
  rs = riseSeq[p, q];
  A = Table[ampl[ti, rs, j], {ti, sub}, {j, 0, q - 1}];
  mat = Table[If[strict && j == 0, A[[i, 1]], A[[i, j + 1]]/sub[[i]]], {j, 0, q - 1}, {i, 1, q}];
  c = LinearSolve[mat, ConstantArray[1, q]];
  s0 = Floor[p/q]; j0 = Mod[1, q];
  rho = Sum[c[[i]] A[[i, j0 + 1]] sub[[i]]^s0, {i, 1, q}];
  Re[(1 - rho)/2]];
palindromicQ[poly_] := With[{cl = CoefficientList[poly, x]}, cl === Reverse[cl] || cl === -Reverse[cl]];
Do[
  Module[{p = Numerator[r], q = Denominator[r], cv, cpaclet, dmax, poly, cl},
    cv = cExact[p, q, False, 600];
    cpaclet = BeattyBarrierConstant[r, WorkingPrecision -> 25];
    dmax = Binomial[p + q - 1, q];
    poly = RootApproximant[cv, Min[dmax, 40]];
    poly = If[Head[poly] === Root, MinimalPolynomial[poly, x], Null];
    Print[r, "  C=", N[cv, 20], "  |C-paclet|=", N[Abs[cv - cpaclet], 3], "  degBound=", dmax];
    If[poly =!= Null,
      cl = CoefficientList[poly, x];
      Print["     minpoly: ", poly];
      Print["     deg=", Exponent[poly, x], "  monic=", Last[cl] == 1, "  palindromic=", palindromicQ[poly],
        "  |const|=", Abs[First[cl]], "  p-q=", p - q, "  irreducible=", IrreduciblePolynomialQ[poly],
        "  residual=", N[Abs[poly /. x -> cv], 3]],
      Print["     RootApproximant found nothing up to degree ", Min[dmax, 40]]]],
  {r, {2, 3, 4, 3/2, 5/2, 7/2, 4/3, 5/3, 7/3, 5/4}}];

Print[""];
Print["--- transformation 1/(1-C): norm of 1 - C(3/2) = P(1) for P the minimal polynomial ---"];
P32 = x^6 - 10 x^5 + 39 x^4 - 69 x^3 + 39 x^2 - 10 x + 1;
Print["P(1) = ", P32 /. x -> 1, "   (unit iff +-1)"];

Print[""];
Print["=== H7: maximal-ergodic bound 1/a vs smooth band rho0^a vs actual rho = 1 - 2C ==="];
rho0[a_] := rho /. FindRoot[rho^(a + 1) == 2 rho - 1, {rho, 0.6, 0.999999}, WorkingPrecision -> 30];
Do[
  With[{rr = rho0[a], act = 1 - 2 BeattyBarrierConstant[a, WorkingPrecision -> 20]},
    Print[N[a, 5], "  1/a=", N[1/a, 8], "  rho0^a=", N[rr^a, 8], "  rho0^(a+1)=", N[rr^(a + 1), 8], "  actual=", N[act, 8],
      "  ratio (rho0^a)/(1/a)=", N[a rr^a, 6]]],
  {a, {11/10, 5/4, 3/2, 2, 3, 5, Sqrt[2], Pi}}];

Print[""];
Print["--- atom of the ray measure at slope 1: Sum binom(2m,m)/(2m 4^m) ---"];
Print[Sum[Binomial[2 m, m]/(2 m 4^m), {m, 1, Infinity}]];
