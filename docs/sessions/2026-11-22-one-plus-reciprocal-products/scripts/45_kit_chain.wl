PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
ms[r_] := ms[r] = If[r == 1, {}, SuperparticularRepresentation[r, Method -> "MinimalSum", "Solver" -> "ILP"]];
fOf[r_] := Total@KeyValueMap[(#1 - 1) #2 &, SuperparticularCoordinates[r]];
dft[r_] := Total[ms[r]] - fOf[r];
rows = Table[Module[{m = Ceiling@Log2[p], j = IntegerExponent[p + 1, 2], u, kit, pred},
    u = (p + 1)/2^j; kit = ms[2^m/p];
    pred = Sort@Join[{p}, ms[2^(m - j)/u]];
    {p, kit === pred, MemberQ[kit, p], dft[2^m/p], p - fOf[p + 1] + fOf[p], kit}], {p, Prime@Range[2, PrimePi[999]]}];
Print["K6: primes ", Length[rows], ", kit == {p} u MinSum(2^(m-j)/u): ", Count[rows, r_ /; r[[2]]], ", kit contains p: ", Count[rows, r_ /; r[[3]]]];
Print["   first misses {p, kit}: ", Take[Select[rows, ! #[[2]] &][[All, {1, 6}]], UpTo[8]]];
Print["K7: P(p) >= d(p): ", AllTrue[rows, #[[4]] >= #[[5]] &], "; P(p)/p range ", N@MinMax[rows[[All, 4]]/rows[[All, 1]]], ", median ", N@Median[rows[[All, 4]]/rows[[All, 1]]]];
Print["   P(p) == d(p) (kit = {p} + seeds-free rest): ", Count[rows, r_ /; r[[4]] == r[[5]]]];
Print["   largest P(p)/p: ", Take[SortBy[rows, -#[[4]]/#[[1]] &][[All, {1, 4, 6}]], 4]];
Print["   smallest P(p)/p: ", Take[SortBy[rows, #[[4]]/#[[1]] &][[All, {1, 4, 6}]], 4]];
Export[FileNameJoin[{DirectoryName[$InputFileName], "..", "data", "45_prices.csv"}], Prepend[rows[[All, {1, 4, 5}]], {"p", "price", "d(p)"}]];
