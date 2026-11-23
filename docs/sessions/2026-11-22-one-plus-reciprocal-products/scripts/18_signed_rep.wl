Get[FileNameJoin[{DirectoryName[$InputFileName], "SignedRep.wl"}]];
Get[FileNameJoin[{DirectoryName[$InputFileName], "MinimalRep.wl"}]];
rep[a_] := Fold[(1 + 1/#2) #1 &, 1, a] - 1;
SeedRandom[2026112301];
qs = Table[RandomInteger[{1, 10^6}]/RandomInteger[{1, 10^6}] - 1, 3000];
Print["rep[SignedRep[q]] == q, 3000 random q > -1: ", And @@ (rep[SignedRep[#]] == # & /@ qs)];
Print["FromSignedAddress[SignedAddress[q]] == q: ", And @@ (FromSignedAddress[SignedAddress[#]] == # & /@ qs)];
Print["SignedAddress[FromSignedAddress[t]] == t, 3000 random t: ", And @@ Table[With[{t = RandomInteger[{1, 10^5}]/RandomInteger[{1, 10^5}]}, SignedAddress[FromSignedAddress[t]] == t], 3000]];
Print["never p-1 and -p together: ", NoneTrue[qs, With[{s = SignedRep[#]}, IntersectingQ[Select[s, Positive] + 1, -Select[s, Negative]]] &]];
Print["integers: SignedRep[q] == MinSumRep[q], q <= 2000: ", And @@ Table[SignedRep[q] == MinSumRep[q], {q, 2000}]];
Print["examples (q -> coords, SignedRep, address):"];
Do[Print["  ", q, " -> ", SignedCoords[q], "  ", SignedRep[q], "  ", SignedAddress[q]], {q, {1, 3, 1/3, -1/3, -1/2, 11/9, 32, -1/1000}}];
Print["share of q in Farey 20 with all |e_p| <= 1 (a 'ternary digit' would do): ",
  N@Mean[Boole[Max[Abs@Values@SignedCoords[#], 0] <= 1] & /@ Rest@FareySequence[20]]];
(* Jan: one signed exponent per prime in both systems; how many nonzero ones? *)
cls[q_] := With[{r = q + 1}, If[r == 1, {}, Join[FactorInteger[Numerator[r]], {#1, -#2} & @@@ FactorInteger[Denominator[r]]]] /. {{1, _}} -> {}];
stats[set_, name_] := Module[{sc = Length@cls[#] & /@ set, ss = Length@SignedCoords[#] & /@ set,
    wc = Total[Abs[cls[#][[All, 2]]]] & /@ set, ws = Total@Abs@Values@SignedCoords[#] & /@ set},
  Print[name, ": mean #nonzero classical ", N@Mean[sc], ", signed ", N@Mean[ss],
   "; mean sum|exp| classical ", N@Mean[wc], ", signed ", N@Mean[ws],
   "; signed sparser in ", N@Mean@Boole@MapThread[Less, {ss, sc}], ", equal ", N@Mean@Boole@MapThread[Equal, {ss, sc}]]];
stats[Rest@FareySequence[30], "Farey 30 (q in (0,1])"];
stats[qs, "3000 random q (num, den <= 10^6)"];
stats[Range[2, 10^4] - 1, "integers N = q+1 <= 10^4"];
