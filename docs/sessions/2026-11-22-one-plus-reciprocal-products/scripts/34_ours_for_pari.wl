PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];
intSqrt[n_] := Module[{s = Floor[Sqrt[N[n, IntegerLength[n] + 20]]]}, While[s^2 > n, s--]; While[(s + 1)^2 <= n, s++]; s];
methBfix[d_] := Module[{n = 64, a0 = intSqrt[d], cf, pos, pq, res = Missing[]},
  While[MissingQ[res], cf = ContinuedFraction[intSqrt[d 4^n]/2^n];
    pos = FirstPosition[Rest[cf], 2 a0, {0}][[1]];
    If[pos > 0 && pos < Length[cf] - 3, pq = FromContinuedFraction[cf[[1 ;; pos]]];
      Switch[Numerator[pq]^2 - d Denominator[pq]^2, 1, res = Numerator[pq], -1, res = 2 Numerator[pq]^2 + 1]];
    n *= 2]; res];
ds = Table[Module[{q = NextPrime[10^e]}, While[Mod[q, 4] != 3, q = NextPrime[q]]; q], {e, 4, 10}];
Do[Module[{t, x}, {t, x} = AbsoluteTiming@TimeConstrained[methBfix[d], 300, $Aborted];
  Print[d, " ", If[x === $Aborted, -1, IntegerLength[x]], " ", If[x === $Aborted, -1, Mod[x, 10^9 + 7]], " B' ", Round[1000 t, 0.1], " ms"]], {d, ds}];
