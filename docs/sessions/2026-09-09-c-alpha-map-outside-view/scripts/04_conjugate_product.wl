(* 04_conjugate_product.wl — exact minimal polynomial of C(p/q) via the product over all q-subsets S of the
   master roots of (x - C_S), C_S = boundary-system value built from the roots in S (a symmetric function of all
   roots, hence in Q[x]); factor and pick the factor vanishing at the true C. Tests the conjecture
   "palindromic iff p = q + 1" at 5/4 and 7/3 (LLL at 2000 digits was insufficient: script 03). *)
masterPoly[p_, q_] := Cancel[(t^(p + q) - (2 t - 1)^q)/(t - 1)];
riseSeq[p_, q_] := Table[Floor[p (j + 1)/q] - Floor[p j/q], {j, 0, q - 1}];
ampl[ti_, rs_, j_] := Product[(2 ti - 1)/ti^(rs[[m + 1]] + 1), {m, 0, j - 1}];
cFromRoots[sub_, p_, q_] := Module[{rs = riseSeq[p, q], A, mat, c, s0, j0, rho},
  A = Table[ampl[ti, rs, j], {ti, sub}, {j, 0, q - 1}];
  mat = Table[A[[i, j + 1]]/sub[[i]], {j, 0, q - 1}, {i, 1, q}];
  c = LinearSolve[mat, ConstantArray[1, q]];
  s0 = Floor[p/q]; j0 = Mod[1, q];
  rho = Sum[c[[i]] A[[i, j0 + 1]] sub[[i]]^s0, {i, 1, q}];
  (1 - rho)/2];
palindromicQ[poly_] := With[{cl = CoefficientList[poly, x]}, cl === Reverse[cl] || cl === -Reverse[cl]];
Do[
  Module[{p = Numerator[r], q = Denominator[r], roots, subsets, vals, cTrue, poly, cl, dev, ipoly, fac, mine, time},
    {time, roots} = AbsoluteTiming[t /. NSolve[masterPoly[p, q] == 0, t, WorkingPrecision -> 500]];
    subsets = Subsets[roots, {q}];
    vals = cFromRoots[#, p, q] & /@ subsets;
    cTrue = Re[cFromRoots[Select[roots, Abs[#] < 1 &], p, q]];
    poly = Expand[Times @@ ((x - #) & /@ vals)];
    cl = CoefficientList[poly, x];
    dev = Max[Abs[Im[cl]]];
    ipoly = Round[Re[cl]];
    Print[r, "  #roots=", Length[roots], "  #subsets=", Length[subsets], "  C=", N[cTrue, 25]];
    Print["     max |Im coef|=", N[dev, 3], "  max |coef - round|=", N[Max[Abs[Re[cl] - ipoly]], 3],
      "  leading=", Last[ipoly], "  maxcoef=", N[Max[Abs[ipoly]], 4], "  (", Round[time], " s roots)"];
    fac = FactorList[ipoly . x^Range[0, Length[ipoly] - 1]];
    Print["     factor degrees: ", Exponent[#[[1]], x] & /@ fac];
    mine = SelectFirst[fac, Exponent[#[[1]], x] > 0 && Abs[N[#[[1]] /. x -> cTrue, 50]] < 10^-200 &];
    If[mine =!= Missing["NotFound"],
      With[{mp = mine[[1]], mcl = CoefficientList[mine[[1]], x]},
        Print["     minpoly of C: deg=", Exponent[mp, x], "  monic=", Abs[Last[mcl]] == 1,
          "  palindromic=", palindromicQ[mp], "  |const|=", Abs[First[mcl]], "  factored: ", FactorInteger[Abs[First[mcl]]],
          "  p-q=", p - q, "  multiplicity=", mine[[2]], "  irreducible=", IrreduciblePolynomialQ[mp],
          "  residual=", N[Abs[mp /. x -> cTrue], 3]];
        If[Exponent[mp, x] <= 40, Print["     ", mp]]],
      Print["     no factor vanishes at C (precision problem?)"]]],
  {r, {3/2, 4/3, 5/3, 5/4, 7/3, 6/5}}];
