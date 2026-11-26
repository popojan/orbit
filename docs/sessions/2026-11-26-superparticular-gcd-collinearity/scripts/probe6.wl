(* Pre-registered probe 6 (README section 24): pencil through (1/2, 1/2) to N = 16000, slopes of height <= 30 *)
dir = DirectoryName[$InputFileName]; PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
nMax = 16000; hMax = 30; buckets = {4000, 8000, 16000};
LaunchKernels[4];
ParallelEvaluate[PacletDirectoryLoad[DirectoryName[dir, 4]]; << Orbit`];
With[{nm = nMax, hm = hMax, bk = buckets}, ParallelEvaluate[
   cs = Table[SuperparticularCoordinates[n], {n, nm}];
   sg[k_, b_] := With[{c1 = cs[[k]], c2 = cs[[b]]}, Times @@ KeyValueMap[(#1/(#1 - 1))^Min[#2, Lookup[c2, #1, 0]] &, KeyIntersection[{c1, c2}][[1]]]];
   (* counts per {slope, bucket index} for q = r mod 4 *)
   run[r_] := Module[{cnt = <||>, s, bi},
     Do[bi = First@FirstPosition[bk, x_ /; q <= x];
      Do[If[CoprimeQ[k, q], s = (q - 2 sg[k, q - k])/(q - 2 k);
        If[Numerator[s] <= hm && Denominator[s] <= hm, cnt[{s, bi}] = Lookup[cnt, Key[{s, bi}], 0] + 1]], {k, 1, Ceiling[q/2] - 1}], {q, 3 + Mod[r - 3, 4], nm, 4}];
     cnt]]];
t = First@AbsoluteTiming[parts = ParallelTable[run[r], {r, 0, 3}]];
tot = Merge[parts, Total];
Do[With[{c = Merge[KeyValueMap[#1[[1]] -> #2 &, KeySelect[tot, #[[2]] <= b &]], Total]}, With[{gen = KeyDrop[c, {1}]},
    With[{best = Max@Values@gen}, Print["N=", buckets[[b]], ": longest generic pencil line (slope height <= 30) ", best + 1, " points, ratio ", N[(best + 1)/buckets[[b]]],
      ", slopes ", Keys@Select[gen, # == best &], "; top 5 ", Take[SortBy[Normal@gen, -Last[#] &], 5]]]]], {b, 3}];
Print["time ", Round[t], " s"];
Put[tot, FileNameJoin[{DirectoryName[dir], "data", "probe6-pencil16000.m"}]];
CloseKernels[];
