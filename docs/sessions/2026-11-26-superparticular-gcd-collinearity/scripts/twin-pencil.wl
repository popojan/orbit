(* Pre-registered control run (twin-control.md, D2): the pencil through the vertex a = 1/2 in four charts.
   Points k/q < 1/2 with chart value v = q*value; pencil parameter c = (b - v)/(k - v), b = q - k (c = psi(Y)/psi(X)); a line c and its
   mirror image 1/c have the same length, so points are keyed by max(c, 1/c). Usage: wolframscript -file twin-pencil.wl Nmax *)
Get[FileNameJoin[{DirectoryName[$InputFileName], "twin-lib.wl"}]];
nMax = ToExpression[$ScriptCommandLine[[2]]]; snaps = Select[{100, 250, 500, 1000, 2000}, # <= nMax &]; If[! MemberQ[snaps, nMax], AppendTo[snaps, nMax]];
data = FileNameJoin[{DirectoryName[DirectoryName[$InputFileName]], "data"}];
charts = {{"pratt", "meet"}, {"rand", "meet"}, {"twin", "join"}, {"twin", "meet"}}; cs2 = Range[2, 10];
res = <|"Nmax" -> nMax|>;
Do[Module[{sys = ch[[1]], chart = ch[[2]], ps, E, logs, cnt = <||>, forcedX = 0, forcedY = 0, ex = AssociationThread[cs2, 0.], onInt = {}, snap = <||>, t0 = AbsoluteTime[]},
   {ps, E, logs} = dense[sys, nMax];
   (* in the join chart k/v and b/v are reciprocals of f-values: the pair is (1/T(k/v), 1/T(b/v)) *)
   pm = If[chart === "join", -1, 1];
   Do[Module[{ks = Select[Range[1, Ceiling[q/2] - 1], CoprimeQ[#, q] &], bs, rk, rb, mn, fl, v, c, keys, nq, tot, gen},
     If[ks =!= {}, bs = q - ks; rk = E[[ks]]; rb = E[[bs]]; mn = (rk + rb - Abs[rk - rb])/2;
      (* integral side by rounding the float product; the other side from meet * join = k b *)
      If[{sys, chart} === {"twin", "meet"} || {sys, chart} === {"twin", "join"},
       fl = Exp[N[(rk + rb - mn) . logs]]; If[Max[Abs[fl - Round[fl]]/fl] > 10^-9, Print["non-integral join at q = ", q]; Abort[]];
       v = If[chart === "join", Round[fl], ks bs/Round[fl]],
       fl = Exp[N[mn . logs]]; If[Max[Abs[fl - Round[fl]]/fl] > 10^-9, Print["non-integral meet at q = ", q]; Abort[]]; v = Round[fl]];
      forcedX += Count[v - ks, 0]; forcedY += Count[v - bs, 0];
      gen = Flatten@Position[(v - ks) (v - bs), x_ /; x != 0, {1}];
      c = (bs[[gen]] - v[[gen]])/(ks[[gen]] - v[[gen]]); keys = If[# > 1, #, 1/#] & /@ c;
      Scan[(cnt[#] = Lookup[cnt, #, 0] + 1) &, keys];
      onInt = Join[onInt, Pick[Transpose[{keys, ks[[gen]], bs[[gen]], v[[gen]]}], IntegerQ[#] && # <= 10 & /@ keys]];
      (* exact expectation under null C (values permuted inside the class): both targets, for c and for 1/c *)
      nq = Counts[v]; tot = N@Length@ks;
      Do[ex[cc] += (Total[Lookup[nq, (cc ks - bs)/(cc - 1), 0]] + Total[Lookup[nq, (cc bs - ks)/(cc - 1), 0]])/tot, {cc, cs2}]];
     If[MemberQ[snaps, q], With[{best = Max[0, Values@cnt]},
       snap[q] = <|"Lambda" -> best + 1, "argmax" -> Keys@Select[cnt, # == best &], "top" -> Take[Reverse@SortBy[Normal@cnt, Last], UpTo[8]],
         "Lc" -> (Lookup[cnt, #, 0] + 1 & /@ cs2), "Ec" -> (ex[#] + 1 & /@ cs2), "forced" -> {forcedX, forcedY}, "lines" -> Length@cnt,
         "points" -> Total@cnt + forcedX + forcedY|>;
       Print[sys, " ", chart, " N=", q, ": Lambda ", best + 1, " (", N[(best + 1)/q], " N) at c = ", Take[snap[q]["argmax"], UpTo[4]], "; L_c, c=2..10: ", snap[q]["Lc"],
        "; forced ", {forcedX, forcedY}, " (", Round[AbsoluteTime[] - t0], " s)"]]]], {q, 3, nMax}];
   (* points on the integer lines c = 2..10 at Nmax: how many are prime pairs (X, Y) *)
   res[{sys, chart}] = <|"snap" -> snap, "primePairs" -> Table[With[{pts = Select[onInt, #[[1]] == cc &]},
        {Length@pts, Count[pts, p_ /; PrimeQ[addr[sys, p[[2]]/p[[4]]]^pm] && PrimeQ[addr[sys, p[[3]]/p[[4]]]^pm]]}], {cc, cs2}]|>;
   Print["   null C expectation, c=2..10: ", Round[snap[nMax]["Ec"], .1], ";  {points, prime pairs} per c: ", res[{sys, chart}]["primePairs"]];
   Put[res, FileNameJoin[{data, "twin-pencil-N" <> ToString[nMax] <> ".m"}]]], {ch, charts}];
