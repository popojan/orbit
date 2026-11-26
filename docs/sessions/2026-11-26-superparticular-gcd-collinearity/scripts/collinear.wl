(* Collinear points of a -> (a, g(a)), g = Signed common part of a and 1 - a; line counts and null model C *)
PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName, 5]}]]; << Orbit`;

co = SuperparticularCoordinates;
(* Signed common part: same-sign minimum of the coordinates of a and 1 - a, prime by prime *)
gC[a_] := With[{ea = co[a], eb = co[1 - a]}, Times @@ KeyValueMap[With[{u = #2, v = Lookup[eb, #1, 0]},
    If[u v > 0, (#1/(#1 - 1))^(Sign[u] Min[Abs[u], Abs[v]]), 1]] &, ea]];
(* a = k/q, g = j/q (Den g | Den a) gives the projective point [k : j : q] *)
hom[pts_] := With[{q = Denominator[pts[[All, 1]]]}, Transpose[{pts[[All, 1]] q, pts[[All, 2]] q, q}]];

(* normalised cross product of every pair, encoded as one machine integer *)
pairCodes = Compile[{{H, _Integer, 2}, {M, _Integer}, {B, _Integer}},
  Module[{n = Length[H], out, t = 0, c1, c2, c3, g, s, u, v, w},
   out = Table[0, {n (n - 1)/2}];
   Do[c1 = H[[i, 2]] H[[j, 3]] - H[[i, 3]] H[[j, 2]]; c2 = H[[i, 3]] H[[j, 1]] - H[[i, 1]] H[[j, 3]];
    c3 = H[[i, 1]] H[[j, 2]] - H[[i, 2]] H[[j, 1]];
    (* inline Euclid: GCD inside Compile calls back to the evaluator *)
    u = Abs[c1]; v = Abs[c2]; While[v != 0, w = Mod[u, v]; u = v; v = w];
    v = Abs[c3]; While[v != 0, w = Mod[u, v]; u = v; v = w]; g = u;
    s = If[c1 != 0, Sign[c1], If[c2 != 0, Sign[c2], Sign[c3]]] ;
    t++; out[[t]] = ((s Quotient[c1, g] + M) B + (s Quotient[c2, g] + M)) B + (s Quotient[c3, g] + M), {i, n - 1}, {j, i + 1, n}];
   out], CompilationTarget -> "C", RuntimeOptions -> "Speed"];

(* {codes, points per line} for lines with >= 3 points; m points <-> m(m-1)/2 pairs *)
lineTable[pts_] := Module[{H = hom[pts], M, B, s, br, len, cod, m},
  M = 2 Max[Abs[H]]^2 + 1; B = 2 M + 1;
  s = Sort@pairCodes[H, M, B];
  br = Join[Flatten@SparseArray[Unitize@Differences[s]]["NonzeroPositions"], {Length@s}];
  len = Differences@Prepend[br, 0]; cod = s[[br]];
  m = Round[(1 + Sqrt[1. + 8 len])/2];
  {Pick[cod, UnitStep[m - 3], 1], Pick[m, UnitStep[m - 3], 1], M, B}];

(* line l1 a + l2 g + l3 = 0; 1: through (0,0) (x fixed), 2: through (1,0) (y fixed), 3: horizontal (g fixed), 4: generic *)
lineTypes[cod_, M_, B_] := Module[{l3 = Mod[cod, B] - M, l1 = Quotient[cod, B^2] - M},
  1 + (1 - Unitize[l3]) 0 + Unitize[l3] (1 + (1 - Unitize[l1 + l3]) 0 + Unitize[l1 + l3] (1 + Unitize[l1]))];

(* counts of lines with >= k points, k = 3..kmax: {generic, all}; and the longest generic line *)
lineStats[pts_, kmax_] := Module[{cod, m, M, B, ty, mg},
  {cod, m, M, B} = lineTable[pts]; ty = lineTypes[cod, M, B]; mg = Pick[m, ty, 4];
  {Table[Count[mg, x_ /; x >= k], {k, 3, kmax}], Table[Count[m, x_ /; x >= k], {k, 3, kmax}], Max[0, mg]}];

fareyPoints[n_] := {#, gC[#]} & /@ Select[FareySequence[n], 0 < # < 1 &];

(* null C: permute the actual g values among the a < 1/2 of equal denominator, mirror to a > 1/2 *)
nullCMaker[pts_] := Module[{half = Select[pts, #[[1]] < 1/2 &], mid = Select[pts, #[[1]] == 1/2 &], idx},
  idx = GatherBy[Range@Length@half, Denominator[half[[#, 1]]] &];
  Function[Module[{gs = half[[All, 2]]}, Do[gs[[i]] = gs[[RandomSample[i]]], {i, idx}];
    Join[Transpose[{half[[All, 1]], gs}], mid, Transpose[{1 - half[[All, 1]], gs}]]]]];

(* full length histograms {generic, all} as <|m -> #lines with exactly m points|> *)
lineHist[pts_] := Module[{cod, m, M, B, ty}, {cod, m, M, B} = lineTable[pts]; ty = lineTypes[cod, M, B];
  {Counts[Pick[m, ty, 4]], Counts[m]}];

(* ---- variant g restricted to a set of primes; Den g need not divide Den a ---- *)
gVar[a_, keep_] := With[{ea = co[a], eb = co[1 - a]}, Times @@ KeyValueMap[With[{u = #2, v = Lookup[eb, #1, 0]},
    If[u v > 0 && keep[#1], (#1/(#1 - 1))^(Sign[u] Min[Abs[u], Abs[v]]), 1]] &, ea]];
homG[pts_] := With[{d = LCM @@@ Denominator[pts]}, Transpose[{pts[[All, 1]] d, pts[[All, 2]] d, d}]];
(* normalised cross product hashed by two moduli (2^31 - 1, a prime below 2^29), line type in the low 2 bits;
   the single-integer code of pairCodes overflows once coordinates exceed about 700 *)
pairHash = Compile[{{H, _Integer, 2}},
  Module[{n = Length[H], out, t = 0, c1, c2, c3, g, s, u, v, w, h1, h2, ty, p1 = 2147483647, p2 = 536870909, k1 = 1000003, k2 = 999983},
   out = Table[0, {n (n - 1)/2}];
   Do[c1 = H[[i, 2]] H[[j, 3]] - H[[i, 3]] H[[j, 2]]; c2 = H[[i, 3]] H[[j, 1]] - H[[i, 1]] H[[j, 3]];
    c3 = H[[i, 1]] H[[j, 2]] - H[[i, 2]] H[[j, 1]];
    u = Abs[c1]; v = Abs[c2]; While[v != 0, w = Mod[u, v]; u = v; v = w];
    v = Abs[c3]; While[v != 0, w = Mod[u, v]; u = v; v = w]; g = u;
    s = If[c1 != 0, Sign[c1], If[c2 != 0, Sign[c2], Sign[c3]]];
    c1 = s Quotient[c1, g]; c2 = s Quotient[c2, g]; c3 = s Quotient[c3, g];
    ty = If[c3 == 0, 0, If[c1 + c3 == 0, 1, If[c1 == 0, 2, 3]]];
    h1 = Mod[Mod[Mod[c1, p1] k1 + Mod[c2, p1], p1] k1 + Mod[c3, p1], p1];
    h2 = Mod[Mod[Mod[c1, p2] k2 + Mod[c2, p2], p2] k2 + Mod[c3, p2], p2];
    t++; out[[t]] = 4 (h1 536870912 + h2) + ty, {i, n - 1}, {j, i + 1, n}];
   out], CompilationTarget -> "C", RuntimeOptions -> "Speed"];
lineHistG[pts_] := Module[{s = Sort@pairHash[homG[pts]], br, len, m, ty},
  br = Join[Flatten@SparseArray[Unitize@Differences[s]]["NonzeroPositions"], {Length@s}];
  len = Differences@Prepend[br, 0]; m = Round[(1 + Sqrt[1. + 8 len])/2]; ty = 1 + Mod[s[[br]], 4];
  (* pairs only (m = 2) are not lines of interest, as in lineTable *)
  ty = Pick[ty, UnitStep[m - 3], 1]; m = Pick[m, UnitStep[m - 3], 1];
  {Counts[Pick[m, ty, 4]], Counts[m]}];

(* lattice meet: plain coordinatewise min; homogeneous, meet(a, 1 - a) q = g(k, q - k) for a = k/q *)
gMeet[a_] := With[{ea = co[a], eb = co[1 - a]}, With[{ps = Union[Keys@ea, Keys@eb]},
   Times @@ ((#/(# - 1))^Min[Lookup[ea, #, 0], Lookup[eb, #, 0]] & /@ ps)]];

(* ---- coordinate shuffle: permute the common coordinates of a set of primes P inside denominator classes ---- *)
commonCoords[a_] := With[{ea = co[a], eb = co[1 - a]}, Association@KeyValueMap[With[{u = #2, v = Lookup[eb, #1, 0]},
     If[u v > 0, #1 -> Sign[u] Min[Abs[u], Abs[v]], Nothing]] &, ea]];
gFromCoords[c_] := Times @@ KeyValueMap[(#1/(#1 - 1))^#2 &, c];
(* returns a function that draws one shuffled point set, symmetric under a -> 1 - a *)
coordShuffleMaker[n_, P_List] := Module[{half = Select[FareySequence[n], 0 < # < 1/2 &], cs, idx, mid},
  cs = commonCoords /@ half; idx = GatherBy[Range@Length@half, Denominator[half[[#]]] &];
  mid = If[EvenQ[n] || n >= 2, {{1/2, gFromCoords@commonCoords[1/2]}}, {}];
  Function[Module[{part = KeyTake[#, P] & /@ cs, gs},
     Do[part[[i]] = part[[RandomSample[i]]], {i, idx}];
     gs = MapThread[gFromCoords[Join[KeyDrop[#1, P], #2]] &, {cs, part}];
     Join[Transpose[{half, gs}], mid, Transpose[{1 - half, gs}]]]]];

(* conditional shuffle: permute the P-part only inside strata of equal remaining coordinates ("conditional"),
   or inside random groups with the same sizes ("matched") *)
coordStrataMaker[n_, P_List, mode_] := Module[{half = Select[FareySequence[n], 0 < # < 1/2 &], cs, cls, mid},
  cs = commonCoords /@ half; cls = GatherBy[Range@Length@half, Denominator[half[[#]]] &];
  mid = {{1/2, gFromCoords@commonCoords[1/2]}};
  Function[Module[{part = KeyTake[#, P] & /@ cs, groups, gs},
     groups = Join @@ Table[With[{st = GatherBy[c, KeySort@KeyDrop[cs[[#]], P] &]},
        If[mode === "conditional", st, With[{perm = RandomSample[c]}, TakeList[perm, Length /@ st]]]], {c, cls}];
     Do[part[[gr]] = part[[RandomSample[gr]]], {gr, groups}];
     gs = MapThread[gFromCoords[Join[KeyDrop[#1, P], #2]] &, {cs, part}];
     Join[Transpose[{half, gs}], mid, Transpose[{1 - half, gs}]]]]];

(* restricted null: permute g among a = k/q < 1/2 with equal q and equal k mod m ("residue"),
   or inside random groups of the same sizes ("matched"); mirrored to 1 - a *)
nullResidueMaker[pts_, m_, mode_] := Module[{half = Select[pts, #[[1]] < 1/2 &], mid = Select[pts, #[[1]] == 1/2 &], res, cls},
  cls = GatherBy[Range@Length@half, Denominator[half[[#, 1]]] &];
  res = Table[GatherBy[c, Mod[Numerator[half[[#, 1]]], m] &], {c, cls}];
  Function[Module[{gs = half[[All, 2]], groups},
     groups = Join @@ If[mode === "residue", res, MapThread[TakeList[RandomSample[#1], Length /@ #2] &, {cls, res}]];
     Do[gs[[gr]] = gs[[RandomSample[gr]]], {gr, groups}];
     Join[Transpose[{half[[All, 1]], gs}], mid, Transpose[{1 - half[[All, 1]], gs}]]]]];
