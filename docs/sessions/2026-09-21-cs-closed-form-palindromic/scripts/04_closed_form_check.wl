(* 04_closed_form_check.wl
   Tests the PRE-REGISTERED hypotheses A1-A7 of README.md against the 2026-09-09 machinery.

   A4 (load-bearing):  C_S == Product_{i in S} (1 - y_i)   exactly, for every q-subset S,
   where y_i are the roots of N(y) = (y^(p+q) - 2y^q + 1)/(y-1) and t_i = y_i^q.

   FALSIFIED IF: any subset at any slope shows |C_S - Prod(1-y_i)| above round-off.

   cFromRoots / masterPoly / riseSeq / ampl are copied verbatim from
   docs/sessions/2026-09-09-c-alpha-map-outside-view/scripts/04_conjugate_product.wl *)

masterPoly[p_, q_] := Cancel[(t^(p + q) - (2 t - 1)^q)/(t - 1)];
kernelPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];
riseSeq[p_, q_] := Table[Floor[p (j + 1)/q] - Floor[p j/q], {j, 0, q - 1}];
ampl[ti_, rs_, j_] := Product[(2 ti - 1)/ti^(rs[[m + 1]] + 1), {m, 0, j - 1}];
cFromRoots[sub_, p_, q_] := Module[{rs = riseSeq[p, q], A, mat, c, s0, j0, rho},
  A = Table[ampl[ti, rs, j], {ti, sub}, {j, 0, q - 1}];
  mat = Table[A[[i, j + 1]]/sub[[i]], {j, 0, q - 1}, {i, 1, q}];
  c = LinearSolve[mat, ConstantArray[1, q]];
  s0 = Floor[p/q]; j0 = Mod[1, q];
  rho = Sum[c[[i]] A[[i, j0 + 1]] sub[[i]]^s0, {i, 1, q}];
  (1 - rho)/2];

prec = 250;
tol = 10^-150;

Do[
 Module[{p = Numerator[r], q = Denominator[r], yv, tv, tvDirect, n, idx, subs,
   cDirect, cClosed, errA4, q1vals, errA3, prodAll, predNorm, cTrue, s0, pairErr, mj},

  yv = y /. NSolve[kernelPoly[p, q] == 0, y, WorkingPrecision -> prec];
  n = Length[yv]; idx = Range[n];
  tv = yv^q;
  tvDirect = t /. NSolve[masterPoly[p, q] == 0, t, WorkingPrecision -> prec];

  Print["==================== alpha = ", r, "   p-q = ", p - q,
    "   n = ", n, "   q = ", q];

  (* root correspondence t_i = y_i^q *)
  Print["  t_i = y_i^q matches roots of M?  max pairing error = ",
    N[Max[Abs[SortBy[tv, {Re, Im}] - SortBy[tvDirect, {Re, Im}]]], 3]];

  (* A1: m_j = p j mod q is a permutation of 0..q-1 *)
  mj = Table[Mod[p j, q], {j, 0, q - 1}];
  Print["  A1  m_j = p j mod q = ", mj, "   permutation? ", Sort[mj] === Range[0, q - 1]];

  (* sanity: N(1) = M(1) = p - q *)
  Print["  N(1) = ", N[Chop[Times @@ (1 - yv)], 12],
    "    M(1) = ", N[Chop[Times @@ (1 - tv)], 12], "    expected ", p - q];

  subs = Subsets[idx, {q}];

  (* A4: closed form vs the boundary-system value *)
  cDirect = cFromRoots[tv[[#]], p, q] & /@ subs;
  cClosed = (Times @@ (1 - yv[[#]])) & /@ subs;
  errA4 = Max[Abs[cDirect - cClosed]];
  Print["  A4  #subsets = ", Length[subs], "   max |C_S - Prod(1-y_i)| = ", N[errA4, 3],
    "   ", If[errA4 < tol, "CONFIRMED", "*** FALSIFIED ***"]];

  (* A3: Q_S(1) = 2 via explicit polynomial division *)
  q1vals = Table[
    With[{PiS = Expand[Times @@ ((y - #) & /@ yv[[s]])]},
     PolynomialQuotient[y^(p + q), PiS, y] /. y -> 1],
    {s, Take[subs, UpTo[6]]}];
  errA3 = Max[Abs[q1vals - 2]];
  Print["  A3  Q_S(1) on ", Length[q1vals], " subsets: max |Q_S(1) - 2| = ", N[errA3, 3],
    "   ", If[errA3 < tol, "CONFIRMED", "*** FALSIFIED ***"]];

  (* A5: product over all subsets *)
  prodAll = Times @@ cClosed;
  predNorm = (p - q)^Binomial[n - 1, q - 1];
  Print["  A5  Prod_S C_S = ", N[Chop[prodAll], 12], "   predicted (p-q)^Binomial(n-1,q-1) = ",
    predNorm, "   ", If[Abs[prodAll - predNorm] < tol Max[1, predNorm], "CONFIRMED", "*** FALSIFIED ***"]];

  (* A6/A7: complementation *)
  If[n - q === q,
   pairErr = Max[Table[
      (Times @@ (1 - yv[[s]])) (Times @@ (1 - yv[[Complement[idx, s]]])) - 1 // Abs,
      {s, subs}]];
   Print["  A7  p = q+1: max |C_S C_S^c - 1| over ", Length[subs], " pairs = ", N[pairErr, 3],
     "   ", If[pairErr < tol, "CONFIRMED (palindromic)", "*** FALSIFIED ***"]],
   Print["  A7  p != q+1: |S^c| = ", n - q, " != q, no pairing (expect non-palindromic)"]];

  (* the true constant *)
  s0 = Select[idx, Abs[yv[[#]]] < 1 &];
  cTrue = Times @@ (1 - yv[[s0]]);
  Print["  C(", r, ") = ", N[Re[Chop[cTrue]], 20], "   (#sub-unit roots = ", Length[s0], ")"];
  Print[""]],
 {r, {2, 3, 3/2, 5/2, 4/3, 5/3, 7/2, 5/4, 7/3, 6/5}}];
