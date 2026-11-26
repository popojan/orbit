(* Pre-registered probe 5 (README section 23): growth of the longest line in the pencil through (1/2, 1/2), meet chart *)
PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
nMax = 4000; snaps = {100, 250, 500, 1000, 2000, 4000};
cs = Table[SuperparticularCoordinates[n], {n, nMax}];
(* sgcd of integers from cached coordinates *)
sg[k_, b_] := With[{c1 = cs[[k]], c2 = cs[[b]]}, Times @@ KeyValueMap[(#1/(#1 - 1))^Min[#2, Lookup[c2, #1, 0]] &, KeyIntersection[{c1, c2}][[1]]]];
(* slope of the line through (1/2, 1/2) and (k/q, m); a < 1/2 only: generic lines of the pencil lie in one half *)
cnt = <||>; out = {};
Do[
  Scan[(cnt[#] = Lookup[cnt, #, 0] + 1) &, Table[If[CoprimeQ[k, q], (q - 2 sg[k, q - k])/(q - 2 k), Nothing], {k, 1, Ceiling[q/2] - 1}]];
  If[MemberQ[snaps, q],
   With[{gen = KeyDrop[cnt, {1}]}, With[{best = Max@Values@gen}, With[{arg = Keys@Select[gen, # == best &]},
       Print["N=", q, ": longest generic pencil line ", best + 1, " points (incl. a = 1/2), ratio to N ", N[(best + 1)/q], ", slopes ", Take[arg, UpTo[4]],
        "; structured line s = 1: ", Lookup[cnt, 1, 0] + 1, " points"];
       AppendTo[out, {q, best + 1, arg}]]]]], {q, 3, nMax}];
Put[out, FileNameJoin[{DirectoryName[DirectoryName[$InputFileName]], "data", "probe5-pencil.m"}]];
With[{r = out[[All, 2]]/N[out[[All, 1]]]}, Print["ratio Lambda/N at 4000 over 250: ", r[[-1]]/r[[2]], "  fitted exponent of Lambda ~ N^b over 250..4000: ",
  Last@Fit[Log@N@out[[2 ;;, {1, 2}]], {1, x}, x] /. x -> 1]];
