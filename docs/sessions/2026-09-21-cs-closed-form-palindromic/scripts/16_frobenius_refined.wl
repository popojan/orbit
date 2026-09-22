(* 16_frobenius_refined.wl
   Repairs and refines M5' from script 15.

   Two causes of the 7 mismatches there:
     (i) MY BUG: at 5/2 I compared against mp[5/2], the degree-9 MINIMAL polynomial, while the
         Frobenius-orbit count predicts the full degree-15 subset-product polynomial P.  Those
         differ exactly at the one slope where P is reducible over Q.  Fixed here by building
         P from the compound matrix.
     (ii) REAL: an orbit of q-SUBSETS predicts the degree only when the subset PRODUCTS in that
         orbit are pairwise distinct mod r.  When two subsets in one orbit have equal product,
         the value-orbit is shorter and the factor splits.

   M5'' (pre-registered): degrees of P mod r = orbit sizes of Frobenius on the subset PRODUCTS;
   the subset-orbit multiset of script 15 is always a COARSENING of it (each predicted part is
   a sum of actual parts).  FALSIFIED BY: an actual part not fitting inside a predicted part. *)

kerPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];
zetaPoly[p_, q_] := Expand[(-1)^(p + q - 1) (kerPoly[p, q] /. y -> 1 - z)];
companionMat[poly_, var_] := Module[{cl, dd},
  cl = CoefficientList[poly, var]; dd = Length[cl] - 1; cl = cl/Last[cl];
  Join[Table[If[jj == ii + 1, 1, 0], {ii, 1, dd - 1}, {jj, 1, dd}], {-Most[cl]}]];
compoundMat[mat_, q_] := Module[{subs = Subsets[Range[Length[mat]], {q}]},
  Table[Det[mat[[s, t]]], {s, subs}, {t, subs}]];
fullP[p_, q_] := Module[{pp},
  pp = CharacteristicPolynomial[compoundMat[companionMat[zetaPoly[p, q], z], q], x];
  Expand[pp/Coefficient[pp, x, Exponent[pp, x]]]];

permFromType[degs_] := Module[{perm = {}, off = 0},
  Do[perm = Join[perm, off + Append[Range[2, d], 1]]; off += d, {d, degs}]; perm];
orbitSizes[degs_, q_] := Module[{perm = permFromType[degs], n = Total[degs], subs, seen, out = {}},
  subs = Subsets[Range[n], {q}];
  seen = AssociationMap[False &, subs];
  Do[If[! seen[s], Module[{cur = s, sz = 0},
     While[! seen[cur], seen[cur] = True; sz++; cur = Sort[perm[[cur]]]];
     AppendTo[out, sz]]], {s, subs}];
  Sort[out]];

(* can the actual multiset be obtained by splitting the predicted one? greedy exact cover *)
refinesQ[pred_, act_] := Module[{remaining = act, ok = True},
  Do[Module[{target = pk, pool = remaining, pick},
     pick = SelectFirst[Subsets[pool, {1, Min[Length[pool], 8]}], Total[#] == target &];
     If[pick === Missing["NotFound"], ok = False,
      Do[remaining = DeleteCases[remaining, pc, {1}, 1], {pc, pick}]]],
   {pk, Reverse[Sort[pred]]}];
  ok && remaining === {}];

Print["a/b\tr\tNtilde degs\tdeg P\tpredicted (subset orbits)\tactual (P mod r)\tequal\trefines"];
Do[Module[{r0 = spec[[1]], rr = spec[[2]], a, b, zfac, zdegs, pred, pol, pfac, act},
  a = Numerator[r0]; b = Denominator[r0];
  zfac = Select[FactorList[zetaPoly[a, b], Modulus -> rr], Exponent[#[[1]], z] > 0 &];
  If[! AllTrue[zfac, #[[2]] == 1 &],
   Print[r0, "\t", rr, "\tnot squarefree -- skipped"]; Continue[]];
  zdegs = Sort[Exponent[#[[1]], z] & /@ zfac];
  pred = orbitSizes[zdegs, b];
  pol = fullP[a, b];
  pfac = Select[FactorList[pol, Modulus -> rr], Exponent[#[[1]], x] > 0 &];
  act = Sort[Flatten[Table[ConstantArray[Exponent[f[[1]], x], f[[2]]], {f, pfac}]]];
  Print[r0, "\t", rr, "\t", zdegs, "\t", Exponent[pol, x], "\t", pred, "\t", act, "\t",
    pred === act, "\t", If[pred === act, "-", refinesQ[pred, act]]]],
 {spec, {{3/2, 3}, {3/2, 5}, {3/2, 7}, {3/2, 11}, {5/2, 5}, {5/2, 3}, {5/2, 7},
         {5/3, 5}, {5/3, 3}, {5/3, 7}, {4/3, 3}, {4/3, 5}, {4/3, 7},
         {5/4, 5}, {5/4, 3}, {5/4, 7}, {7/2, 7}, {7/2, 3}, {7/2, 5}, {7/3, 7}, {7/3, 5}}}];
