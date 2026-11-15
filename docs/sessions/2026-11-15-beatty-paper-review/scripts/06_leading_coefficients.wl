PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]]; << Orbit`
(* claim: the coefficient of x^(D-j) is (-1)^j Binomial[Binomial[p+q,q], j] while q j < p *)
res = Table[Module[{p = Numerator[r], q = Denominator[r], poly, dd, bb, cs, firstBad},
    poly = BeattyBarrierPolynomial[r, x]; dd = Exponent[poly, x]; bb = Binomial[p + q, q];
    cs = Table[(-1)^j Coefficient[poly, x, dd - j], {j, 0, Min[dd, 12]}];
    firstBad = SelectFirst[Range[0, Min[dd, 12]], cs[[# + 1]] != Binomial[bb, #] &, None];
    {r, dd, bb, "first j with c_j != Binomial[B,j]" -> firstBad, "Ceiling[p/q]" -> Ceiling[p/q],
     "defect there" -> If[firstBad === None, None, cs[[firstBad + 1]] - Binomial[bb, firstBad]]}],
   {r, {3/2, 5/2, 7/2, 9/2, 11/2, 4/3, 5/3, 7/3, 8/3, 10/3, 11/3, 5/4, 7/4, 9/4, 11/4, 6/5, 7/5, 8/5, 9/5}}];
Print /@ res;
(* symbolic variant of the paclet against the closed form *)
Print["symbolic leading terms == Binomial[Binomial[p+q,q], i]: ",
  Table[FullSimplify[FunctionExpand[Coefficient[BeattyBarrierPolynomial[{p, q}, x, 3], x, Binomial[p + q - 1, q] - i] -
       (-1)^i Binomial[Binomial[p + q, q], i]]] === 0, {q, 1, 4}, {i, 1, 3}]];
