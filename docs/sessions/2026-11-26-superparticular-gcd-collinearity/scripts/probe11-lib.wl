(* Probe 11 library (lines-null-and-diamonds.md): nulls C, S, R, X on the half a < 1/2, exact expectations, line utilities *)
dir = DirectoryName[$InputFileName]; Get[FileNameJoin[{dir, "collinear.wl"}]];

(* half chart: rows {k, q, v}, a = k/q < 1/2, v = q * value (an integer for N <= 140 in both charts) *)
halfData[n_, chart_] := Module[{far = Select[FareySequence[n], 0 < # < 1/2 &]},
  Transpose[{Numerator[far], Denominator[far], Denominator[far] (If[chart === "meet", gMeet, gC] /@ far)}]];
(* classes: positions of equal q, sorted by k *)
classesOf[hd_] := SortBy[#, hd[[#, 1]] &] & /@ GatherBy[Range@Length@hd, hd[[#, 2]] &];
(* the mid point a = 1/2 has value 1/2 in both charts *)
fullPoints[hd_, vals_] := With[{a = hd[[All, 1]]/hd[[All, 2]], g = vals/hd[[All, 2]]},
  Join[Transpose[{a, g}], {{1/2, 1/2}}, Transpose[{1 - a, g}]]];

(* null C: uniform permutation of the values inside each class *)
drawC[hd_, cls_] := Module[{v = hd[[All, 3]]}, Do[v[[c]] = v[[RandomSample[c]]], {c, cls}]; v];

(* matched control: null C restricted to a uniformly random subset of about theta n positions of each class *)
drawCm[hd_, cls_, th_] := Module[{v = hd[[All, 3]], idx, m}, Do[m = th Length[c]; m = Floor[m] + Boole[RandomReal[] < FractionalPart[m]];
    idx = RandomSample[c, Min[m, Length[c]]]; v[[idx]] = v[[RandomSample[idx]]], {c, cls}]; v];
(* theta such that the share of moved values matches the target (eight multiplicative corrections on calibration draws) *)
calibrateTheta[hd_, cls_, target_, seed_] := Module[{th = target, mv}, SeedRandom[seed];
  Do[mv = Mean[Table[N@Mean[Unitize[drawCm[hd, cls, th] - hd[[All, 3]]]], {8}]]; th = Min[1, If[mv > 0, th target/mv, 2 th]], {8}]; th];

(* null S: uniform over the labelled permutations inside a class with value(k) <= k.
   Positions in increasing k, each takes a uniform unused value <= k; the number of choices at step i is
   d_i = #{values <= k_i} - (i - 1) whatever was chosen before (nested constraint sets), so every admissible
   labelled permutation has probability 1/Product[d_i] *)
seqSample[ks_, vs_] := Module[{n = Length@ks, sv = Sort[vs], used, out, c, j},
  used = ConstantArray[0, n]; out = ConstantArray[0, n];
  Do[c = LengthWhile[sv, # <= ks[[i]] &];
   j = RandomChoice[Pick[Range[c], used[[;; c]], 0]]; used[[j]] = 1; out[[i]] = sv[[j]], {i, n}]; out];
drawS[hd_, cls_] := Module[{v = hd[[All, 3]]}, Do[v[[c]] = seqSample[hd[[c, 1]], hd[[c, 3]]], {c, cls}]; v];

(* swap chain: perm[[j]] = original position whose label sits at j; a swap needs both labels admissible *)
mcmcPerm = Compile[{{adm, _Integer, 2}, {prop, _Integer, 2}},
  Module[{perm = Range[Length[adm]], a = 0, b = 0, t = 0},
   Do[a = prop[[s, 1]]; b = prop[[s, 2]];
    If[a != b && adm[[perm[[a]], b]] == 1 && adm[[perm[[b]], a]] == 1, t = perm[[a]]; perm[[a]] = perm[[b]]; perm[[b]] = t], {s, Length[prop]}];
   perm], CompilationTarget -> "C", RuntimeOptions -> "Speed"];
cc[r_] := cc[r] = co[r];
(* R, meet chart: value v admissible at k iff v is below k in the lattice (k/v in A) *)
admRmeet[c_, hd_] := Table[Boole[AllTrue[Normal@cc[hd[[i, 3]]], #[[2]] <= Lookup[cc[hd[[j, 1]]], #[[1]], 0] &]], {i, c}, {j, c}];
(* R, Jan's chart: g = v/q admissible at a = k/q iff every coordinate of g lies between 0 and that of a *)
admRjan[c_, hd_] := Table[With[{eg = cc[hd[[i, 3]]/hd[[i, 2]]], ea = cc[hd[[j, 1]]/hd[[j, 2]]]},
    Boole[AllTrue[Normal@eg, With[{u = Lookup[ea, #[[1]], 0]}, #[[2]] u > 0 && Abs[#[[2]]] <= Abs[u]] &]]], {i, c}, {j, c}];
(* X, meet chart: the ray label x = k/v is admissible at k' iff Numerator[x] | k'; new value k'/x *)
admX[c_, hd_] := Table[Boole[Divisible[hd[[j, 1]], Numerator[hd[[i, 1]]/hd[[i, 3]]]]], {i, c}, {j, c}];
mcmcSteps = 200;
(* returns a function drawing one replicate; adms computed once *)
chainMaker[hd_, cls_, admF_, kind_] := Module[{adms = admF[#, hd] & /@ cls},
  Function[Module[{v = hd[[All, 3]], perm, n},
    Do[n = Length@cls[[ci]];
     If[n > 1, perm = mcmcPerm[adms[[ci]], RandomInteger[{1, n}, {mcmcSteps n, 2}]];
      v[[cls[[ci]]]] = If[kind === "value", hd[[cls[[ci]][[perm]], 3]],
        hd[[cls[[ci]], 1]] hd[[cls[[ci]][[perm]], 3]]/hd[[cls[[ci]][[perm]], 1]]]], {ci, Length@cls}];
    v]]];

(* ---- lines l1 a + l2 g + l3 = 0, integer triples, gcd 1, first nonzero entry positive ---- *)
normLine[l_] := With[{g = GCD @@ l}, With[{t = l/g}, t Sign[SelectFirst[t, # != 0 &]]]];
mirrorLine[{l1_, l2_, l3_}] := normLine[{-l1, l2, l1 + l3}];
canonLine[l_] := First@Sort[{normLine[l], mirrorLine[l]}];
(* generic lines only: through (1/2,1/2): P; through (1/2,0): A; through (-1,0) or (2,0): B; else O *)
family[{l1_, l2_, l3_}] := Which[l1 + l2 + 2 l3 == 0, "P", l1 + 2 l3 == 0, "A", l3 == l1 || 2 l1 + l3 == 0, "B", True, "O"];
halfCount[{l1_, l2_, l3_}, hd_, vals_] := Count[l1 hd[[All, 1]] + l2 vals + l3 hd[[All, 2]], 0];
midCount[{l1_, l2_, l3_}] := Boole[l1 + l2 + 2 l3 == 0];
fullCount[l_, hd_, vals_] := halfCount[l, hd, vals] + halfCount[mirrorLine[l], hd, vals] + midCount[l];

(* exact expectation of the count on a line under C and under S; per class data prepared once *)
prepClasses[hd_, cls_] := Table[Module[{ks = hd[[c, 1]], vs = hd[[c, 3]], sv, d},
    sv = Sort[vs]; d = Table[LengthWhile[sv, # <= ks[[i]] &] - i + 1, {i, Length@ks}];
    <|"q" -> hd[[c[[1]], 2]], "ks" -> ks, "cnt" -> Counts[vs], "n" -> Length@ks, "d" -> d|>], {c, cls}];
eHalfC[{l1_, l2_, l3_}, prep_] := Total[With[{cl = #}, Total[Lookup[cl["cnt"], -(l1 cl["ks"] + l3 cl["q"])/l2, 0]]/cl["n"]] & /@ prep];
(* P(position i receives a given labelled value t) = (1/d_i) Product_{j0 <= j < i} (1 - 1/d_j), j0 = first position with k_j >= t *)
eHalfS[{l1_, l2_, l3_}, prep_] := Total[With[{cl = #}, Module[{ks = cl["ks"], d = cl["d"], t, mult, j0},
      Total@Table[t = -(l1 ks[[i]] + l3 cl["q"])/l2; mult = Lookup[cl["cnt"], t, 0];
        If[mult == 0 || t > ks[[i]], 0, j0 = LengthWhile[ks, # < t &] + 1;
         mult Product[1 - 1/d[[j]], {j, j0, i - 1}]/d[[i]]], {i, Length@ks}]]] & /@ prep];
eFull[l_, prep_, eHalf_] := eHalf[l, prep] + eHalf[mirrorLine[l], prep] + midCount[l];

(* line table of a point set: canonical generic lines with lengths, pair mass by type, longest generic *)
lineSummary[pts_, longThr_ : {}] := Module[{cod, m, M, B, ty, sel, gl, gm, cl, mass, ord},
  {cod, m, M, B} = lineTable[pts]; ty = lineTypes[cod, M, B];
  mass = Table[Total[Binomial[Pick[m, ty, t], 2]], {t, 4}];
  sel = Pick[Range@Length@cod, ty, 4]; gm = m[[sel]];
  ord = Ordering[-gm, UpTo[60]];
  gl = canonLine /@ (IntegerDigits[cod[[sel[[ord]]]], B, 3] - M);
  cl = DeleteDuplicatesBy[SortBy[Transpose[{gl, gm[[ord]]}], {-#[[2]], #[[1]]} &], First];
  <|"max" -> Max[0, gm], "top" -> Take[cl, UpTo[10]], "mass" -> mass, "pairs" -> Binomial[Length@pts, 2],
   "hist" -> KeySort@Counts[gm], "long" -> (Total[Binomial[Select[gm, Function[x, x >= #]], 2]] & /@ longThr)|>];
