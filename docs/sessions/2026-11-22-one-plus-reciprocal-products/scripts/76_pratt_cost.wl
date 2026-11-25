(* representation-landscape.md §5 C1: Pratt-basis coordinates of p = 2qr + 1 vs the prime-basis cost PrimeQ[p] *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
SeedRandom[20261125];
findP[d_] := Module[{q, r, p},
  While[True,
    q = RandomPrime[{10^(d - 1), 10^d}]; r = RandomPrime[{10^(d - 1), 10^d}];
    p = 2 q r + 1; If[q != r && PrimeQ[p], Return[p]]]];
SetAttributes[tm, HoldAll]; tm[expr_] := First@AbsoluteTiming[expr];
Do[
  p = findP[d];
  tPrime = Min@Table[tm[PrimeQ[p]], 5];
  ClearSystemCache[]; tFac = tm[FactorInteger[p - 1]];
  ClearSystemCache[];
  tPratt = tm[c = SuperparticularCoordinates[p]];
  ok = FromSuperparticularCoordinates[c] == p;
  Print[StringRiffle[{"D=" <> ToString[d], "digits(p)=" <> ToString[IntegerLength[p]],
    "PrimeQ=" <> ToString[NumberForm[tPrime, 3]], "FactorInteger[p-1]=" <> ToString[NumberForm[tFac, 3]],
    "Pratt=" <> ToString[NumberForm[tPratt, 3]], "ratio=" <> ToString[Round[tPratt/tPrime]],
    "roundtrip=" <> ToString[ok]}, "  "]],
  {d, {10, 15, 20, 25}}]
