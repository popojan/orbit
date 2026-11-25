(* Prototype: square root in the group, returned as a list of a (README §17).
   Square r: halve the signed multiplicities, exact.
   Otherwise: sqrt(r) = c * Prod_k (1 + 1/T_{2^k}(x)), with x from Pell for the squarefree part D0 of
   numerator*denominator, so every q_k is an integer; c is rational and finite (signed list), the
   Cantor tail is truncated to the requested digits. *)
PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
sqrtRep[r_, digits_] := Module[{e = SuperparticularCoordinates[r], m, n, s, d0, x, y, c, kk, qs},
  If[AllTrue[Values[e], EvenQ],
    Return[<|"Exact" -> True, "List" -> SuperparticularRepresentation[FromSuperparticularCoordinates[e/2], Method -> "Signed"]|>]];
  {m, n} = {Numerator[r], Denominator[r]};
  s = Times @@ (#1^Quotient[#2, 2] & @@@ FactorInteger[m n]); d0 = m n/s^2;     (* sqrt(r) = (s/n) sqrt(d0) *)
  {x, y} = PellSolve[d0];
  c = s (x - 1)/(n y);
  kk = Max[1, Ceiling[Log2[digits/N[Log10[x + y Sqrt[d0]]]]]];
  qs = NestList[2 #^2 - 1 &, x, kk - 1];
  <|"Exact" -> False, "Prefactor" -> c, "PrefactorList" -> SuperparticularRepresentation[c, Method -> "Signed"],
    "CantorFactors" -> qs, "Factors" -> kk, "Pell" -> {d0, x, y},
    "List" -> Sort@Join[SuperparticularRepresentation[c, Method -> "Signed"], qs]|>];
Do[With[{res = AbsoluteTiming[sqrtRep[r, 50]]},
  Print["r = ", r, "  (", Round[1000 res[[1]], 0.1], " ms)"];
  If[res[[2, "Exact"]], Print["   exact: ", res[[2, "List"]], "  check: ", SuperparticularProduct[res[[2, "List"]]]^2 == r],
   Print["   Pell D0 = ", res[[2, "Pell", 1]], ", x = ", res[[2, "Pell", 2]], "; prefactor ", res[[2, "Prefactor"]], " = list ", res[[2, "PrefactorList"]],
    "; Cantor factors (", res[[2, "Factors"]], "): ", Short[res[[2, "CantorFactors"]], 2]];
   Print["   digits of SuperparticularProduct[list] vs Sqrt[r]: ",
    Round[-Log10[N[Abs[SuperparticularProduct[res[[2, "List"]]] - Sqrt[r]], 80]], 0.1]]]], {r, {4, 9/4, 100/49, 2, 7, 5/3, 10/7, 61}}];
