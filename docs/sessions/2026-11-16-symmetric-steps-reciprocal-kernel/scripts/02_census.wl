(* Run: wolframscript -file 02_census.wl — tests H1-H5 of ../README.md *)
Get[FileNameJoin[{DirectoryName[$InputFileName], "common.wl"}]];
cMax = 8; pMax = 3000; mDegMax = 6; cSearch = 16; bPairs = 40;

(* Frobenius at p: cycle type on the roots of T, and the weight of g^L in the kernel (Z/2)^m.
   A cycle of length l is negative iff u^l g(u+1/u) stays irreducible mod p. *)
frob[tt_, p_] := Module[{fl = Rest[FactorList[tt, Modulus -> p]], lens, neg, L},
  If[AnyTrue[fl, #[[2]] > 1 &], Return[$Failed]];
  lens = Exponent[#[[1]], t] & /@ fl;
  neg = IrreduciblePolynomialQ[Expand[u^Exponent[#[[1]], t] (#[[1]] /. t -> u + 1/u)], Modulus -> p] & /@ fl;
  L = LCM @@ lens;
  {Sort[lens], Total[Pick[lens, MapThread[#1 && OddQ[L/#2] &, {neg, lens}]]]}];

selfRecQ[f_] := With[{r = Expand[u^Exponent[f, u] (f /. u -> 1/u)]}, r === f || r === Expand[-f]];

analyse[sp_] := Module[{m = Max[sp] - 1, k = Length[sp], q, tt, fq, ft, d1, d2, type, data, types, weights,
    hasTr, hasM1, hasJ, imgS, kerdim, idxMin, idxCert},
  q = qPoly[sp, u]; tt = tPoly[sp, t];
  If[m == 0, Return[<|"S" -> sp, "m" -> 0, "type" -> "trivial"|>]];
  ft = Rest[FactorList[tt]]; fq = Rest[FactorList[q]];
  d1 = Discriminant[tt, t]; d2 = sumSq[sp] nOdd[sp];
  type = Which[Length[fq] == 1 && fq[[1, 2]] == 1, "irreducible",
    Length[ft] > 1 || ft[[1, 2]] > 1, "a", True, "b"];
  If[type =!= "irreducible",
    Return[<|"S" -> sp, "m" -> m, "type" -> type, "degT" -> (Exponent[#[[1]], t] & /@ ft),
      "degQ" -> (Exponent[#[[1]], u] & /@ fq), "selfRec" -> (selfRecQ[#[[1]]] & /@ fq), "d2" -> d2|>]];
  data = DeleteCases[frob[tt, #] & /@ Select[Prime[Range[PrimePi[pMax]]], Mod[d2 d1, #] != 0 &], $Failed];
  types = Union[data[[All, 1]]]; weights = Union[data[[All, 2]]];
  hasTr = AnyTrue[types, Count[#, 2] == 1 && AllTrue[DeleteCases[#, 2], OddQ] &];
  hasM1 = MemberQ[types, Sort[{1, m - 1}]];
  hasJ = AnyTrue[Flatten[types], PrimeQ[#] && # > m/2 && # < m - 2 &];
  imgS = m <= 2 || (hasTr && hasM1) || (! squareQ[d1] && hasJ);
  kerdim = Which[
    AnyTrue[weights, OddQ[#] && 0 < # < m &], m,
    MemberQ[weights, m] && OddQ[m] && (m == 1 || AnyTrue[weights, EvenQ[#] && 0 < # < m &]), m,
    AnyTrue[weights, EvenQ[#] && 0 < # < m &], m - 1,
    MemberQ[weights, m], 1,
    True, 0];
  idxMin = Which[squareQ[d1] && squareQ[d2], 4, squareQ[d1] || squareQ[d2] || squareQ[d1 d2], 2, True, 1];
  idxCert = If[imgS, 2^(m - kerdim), Infinity];
  <|"S" -> sp, "m" -> m, "type" -> type, "d1sq" -> squareQ[d1], "d2" -> d2, "d2sq" -> squareQ[d2],
    "d12sq" -> squareQ[d1 d2], "imgS" -> imgS, "kerdim" -> kerdim, "idxMin" -> idxMin, "idxCert" -> idxCert,
    "certified" -> (idxCert == idxMin)|>];

(* degrees of M = Mahler measure of Q and of K = sqrt(|S|/M), from the 2^m products of one root per pair *)
degMK[sp_] := Module[{m = Max[sp] - 1, k = Length[sp], prec, rts, small, vals, cf, ci, err, poly, x0, fM, sg, kv, fK},
  prec = 100 + 12 2^m;
  rts = u /. NSolve[qPoly[sp, u] == 0, u, WorkingPrecision -> prec];
  small = Select[rts, Abs[#] < 1 &];
  vals = Times @@@ (small^# & /@ Tuples[{1, -1}, m]);
  cf = Fold[ListConvolve[{1, -#2}, #1, {1, -1}, 0] &, {1}, vals];
  ci = Round[Re[cf]]; err = Max[Abs[cf - ci]];
  poly = ci . x^Range[Length[ci] - 1, 0, -1];
  x0 = Re[Times @@ small]; sg = Sign[x0];
  fM = First[SortBy[Select[Rest[FactorList[poly]][[All, 1]], Abs[# /. x -> x0] < 10^-30 &], Exponent[#, x] &]];
  kv = Sqrt[2 k Abs[x0]];
  fK = First[SortBy[Select[Rest[FactorList[Numerator[Together[fM /. x -> sg x^2/(2 k)]]]][[All, 1]],
      Abs[# /. x -> kv] < 10^-30 &], Exponent[#, x] &]];
  {Exponent[fM, x], Exponent[fK, x], N[err, 2]}];

predDeg[r_] := Module[{sp = r["S"], m = r["m"], k},
  k = Length[sp];
  Which[r["type"] =!= "irreducible" || ! r["certified"], Missing[],
    r["idxMin"] == 1, {2^m, If[squareQ[2 k sumSq[sp]] || squareQ[2 k nOdd[sp]], 2^m, 2^(m + 1)]},
    r["idxMin"] == 2 && r["d2sq"], {2^(m - 1), If[squareQ[2 k sumSq[sp]], 2^(m - 1), 2^m]},
    True, Missing[]]];

(* ---- Part A: census c <= cMax ---- *)
sets = Join @@ Table[stepSets[c], {c, 1, cMax}];
res = analyse /@ sets;
nontriv = Select[res, #["m"] > 0 &];
irr = Select[nontriv, #["type"] === "irreducible" &];
Print["PART A: census, c <= ", cMax, ": ", Length[sets], " sets, ", Length[nontriv], " with m >= 1"];
Print["H1 reducible Q: ", Length[nontriv] - Length[irr], " sets"];
Scan[Print["   ", #["S"], " type ", #["type"], "  deg T factors ", #["degT"], "  deg Q factors ", #["degQ"],
    "  self-reciprocal ", #["selfRec"], "  sum s^2 #odd = ", #["d2"]] &, Select[nontriv, #["type"] =!= "irreducible" &]];
Print["H2 irreducible: ", Length[irr], "; certified ", Count[irr, _?(#["certified"] &)],
  "; index 1: ", Count[irr, _?(#["certified"] && #["idxMin"] == 1 &)],
  "; index 2: ", Count[irr, _?(#["certified"] && #["idxMin"] == 2 &)],
  "; index 4: ", Count[irr, _?(#["certified"] && #["idxMin"] == 4 &)]];
Print["   square conditions (sets with index >= 2 forced):"];
Scan[Print["   ", #["S"], "  disc T square: ", #["d1sq"], "  sum s^2 #odd = ", #["d2"], " square: ", #["d2sq"],
    "  product square: ", #["d12sq"], "  certified index ", #["idxCert"]] &, Select[irr, #["idxMin"] > 1 &]];
Print["   NOT certified (group smaller than forced, or certificate not found):"];
Scan[Print["   ", #] &, Select[irr, ! #["certified"] &]];

Print["H4 degrees of M and K, m <= ", mDegMax, " (columns: S+, m, type, index, deg M, deg K, predicted, rounding error)"];
degRows = Table[With[{d = degMK[r["S"]]}, {r["S"], r["m"], r["type"], Lookup[r, "idxMin", "-"], d[[1]], d[[2]], predDeg[r], d[[3]]}],
   {r, Select[nontriv, #["m"] <= mDegMax &]}];
Scan[Print["   ", Row[#, "  "]] &, degRows];
tested = Select[degRows, ! MissingQ[#[[7]]] &];
Print["H4 predictions tested: ", Length[tested], ", agree: ", Count[tested, _?({#[[5]], #[[6]]} == #[[7]] &)],
  ", disagree: ", Select[tested, {#[[5]], #[[6]]} != #[[7]] &][[All, 1]]];
Print["   max rounding error: ", Max[degRows[[All, 8]]]];

(* ---- Part B: Q with a non-self-reciprocal factor ---- *)
Print["PART B1: all coprime pairs {a,b}, b <= ", bPairs];
pairs = Select[Flatten[Table[{a, b}, {b, 2, bPairs}, {a, 1, b - 1}], 1], CoprimeQ @@ # &];
pairRes = Table[With[{fq = Rest[FactorList[qPoly[sp, u]]]}, {sp, Exponent[#[[1]], u] & /@ fq, selfRecQ[#[[1]]] & /@ fq}], {sp, pairs}];
Print["   pairs: ", Length[pairs], "; reducible: ", Select[pairRes, Length[#[[2]]] > 1 &]];
Print["   both sum s^2 and #odd squares: ", Select[pairs, squareQ[sumSq[#]] && squareQ[nOdd[#]] &]];
Print["PART B2: sets with c <= ", cSearch, " and both sum s^2, #odd squares"];
cand = Join @@ Table[Select[stepSets[c], squareQ[sumSq[#]] && squareQ[nOdd[#]] &], {c, 2, cSearch}];
candRes = Table[With[{fq = Rest[FactorList[qPoly[sp, u]]]}, {sp, Exponent[#[[1]], u] & /@ fq, selfRecQ[#[[1]]] & /@ fq}], {sp, cand}];
Print["   candidates: ", Length[cand], "; by size of S+: ", Sort[Tally[Length /@ cand]]];
Print["   with a non-self-reciprocal factor (type b): "];
Scan[Print["   ", #] &, Select[candRes, MemberQ[#[[3]], False] &]];
Print["   reducible with self-reciprocal factors only: ", Select[candRes, Length[#[[2]]] > 1 && FreeQ[#[[3]], False] &][[All, 1]]];

(* ---- Part C: named sets ---- *)
Print["PART C: named sets"];
Scan[Print["   ", analyse[#]] &, {{1, 7}, {5, 12}, {8, 15}, {7, 24}, {20, 21}}];
