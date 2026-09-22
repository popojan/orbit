(* 15_frobenius_subsets.wl
   M5' (pre-registered, formed after seeing the {7,7,7,7,7} split at 5/3 but tested on other
   slopes): the factorisation degrees of P mod r are the ORBIT SIZES of Frobenius acting on
   q-subsets of the roots of Ntilde mod r.

   Reason: the roots of P are the subset products Prod_{i in S} z_i; Frobenius permutes the
   z_i with cycle type = the degrees of the irreducible factors of Ntilde mod r, and carries
   the subset product of S to that of sigma(S).  So P mod r factors into one irreducible per
   Frobenius orbit of q-subsets, of degree the orbit size.

   FALSIFIED BY: a squarefree case where the predicted multiset differs from the actual one. *)

PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];

kerPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];
zetaPoly[p_, q_] := Expand[(-1)^(p + q - 1) (kerPoly[p, q] /. y -> 1 - z)];
mp[alpha_] := MinimalPolynomial[
   BeattyBarrierConstant[alpha, Method -> "KernelRoots", WorkingPrecision -> Infinity], x];

(* permutation of 1..n with the given cycle type, as a list *)
permFromType[degs_] := Module[{perm = {}, off = 0},
  Do[perm = Join[perm, off + Append[Range[2, d], 1]]; off += d, {d, degs}];
  perm];

orbitSizes[degs_, q_] := Module[{perm = permFromType[degs], n = Total[degs], subs, seen, out = {}},
  subs = Subsets[Range[n], {q}];
  seen = AssociationMap[False &, subs];
  Do[If[! seen[s],
    Module[{cur = s, sz = 0},
     While[! seen[cur], seen[cur] = True; sz++; cur = Sort[perm[[cur]]]];
     AppendTo[out, sz]]], {s, subs}];
  Sort[out]];

Print["a/b\tr\tNtilde mod r degs\tsqfree\tpredicted P degs\t\tactual P degs\t\tmatch"];
Do[Module[{r0 = spec[[1]], rr = spec[[2]], a, b, zp, zfac, zdegs, sqfree,
   pred, pol, pfac, act},
  a = Numerator[r0]; b = Denominator[r0];
  zp = zetaPoly[a, b];
  zfac = Select[FactorList[zp, Modulus -> rr], Exponent[#[[1]], z] > 0 &];
  sqfree = AllTrue[zfac, #[[2]] == 1 &];
  zdegs = Sort[Exponent[#[[1]], z] & /@ zfac];
  If[! sqfree, Print[r0, "\t", rr, "\t", zdegs, "\tNO (repeated factor) -- skipped"]; Continue[]];
  pred = orbitSizes[zdegs, b];
  pol = mp[r0];
  pfac = Select[FactorList[pol, Modulus -> rr], Exponent[#[[1]], x] > 0 &];
  act = Sort[Flatten[Table[ConstantArray[Exponent[f[[1]], x], f[[2]]], {f, pfac}]]];
  Print[r0, "\t", rr, "\t", zdegs, "\t\tyes\t", pred, "\t", act, "\t",
    If[pred === act, "OK", "*** DIFFER ***"]]],
 {spec, {{3/2, 3}, {3/2, 5}, {3/2, 7}, {5/2, 5}, {5/2, 3}, {5/2, 7}, {5/2, 11},
         {5/3, 5}, {5/3, 3}, {5/3, 7}, {4/3, 3}, {4/3, 5}, {4/3, 7}, {4/3, 11},
         {5/4, 5}, {5/4, 3}, {7/2, 7}, {7/2, 3}, {7/2, 5}, {7/3, 7}, {7/3, 5}}}];
