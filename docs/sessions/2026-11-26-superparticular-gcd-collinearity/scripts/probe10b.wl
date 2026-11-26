(* Pre-registered probe 10, census (README section 32): all points of the pencil lines of slope height <= 30 at N = 6000
   with their local data: psi(X) = Delta_X/B_X, psi(Y) = Delta_Y/B_Y, parities.  Verification of Prop. 2-4; H62-H64. *)
dir = DirectoryName[$InputFileName]; data = FileNameJoin[{DirectoryName[dir], "data"}];
PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
nMax = 6000; hMax = 30;
cs = Table[SuperparticularCoordinates[n], {n, nMax}];
e2 = Lookup[#, 2, 0] & /@ cs;
sg[k_, b_] := With[{c1 = cs[[k]], c2 = cs[[b]]}, Times @@ KeyValueMap[(#1/(#1 - 1))^Min[#2, Lookup[c2, #1, 0]] &, KeyIntersection[{c1, c2}][[1]]]];
bd[r_] := {Denominator[r], Numerator[r]};
t0 = AbsoluteTime[];
pts = Reap[Do[Do[If[CoprimeQ[k, q], With[{b = q - k}, With[{g = sg[k, b]}, If[g != k, With[{s = (q - 2 g)/(q - 2 k)},
          If[Numerator[s] <= hMax && Denominator[s] <= hMax,
           Sow[<|"c" -> (s + 1)/(s - 1), "px" -> bd[(k - g)/g], "py" -> bd[(b - g)/g], "q" -> q, "par" -> {If[e2[[k]] > e2[[b]], "e", "o"], If[e2[[b]] > e2[[k]], "e", "o"]}|>]]]]]]], {k, 1, Ceiling[q/2] - 1}], {q, 3, nMax}]][[2, 1]];
Put[pts, FileNameJoin[{data, "probe10-census6000.m"}]];
Print["N = ", nMax, ": ", Length[pts], " points on ", Length@Union[#c & /@ pts], " lines (", Round[AbsoluteTime[] - t0], " s)"];
(* ---- verification of the proved statements on every point ---- *)
u[r_] := Numerator[r["c"]]; w[r_] := Denominator[r["c"]];
chk2[r_] := Module[{bx, dx, by, dy, gB, gD, u1, u2, w1, w2}, {bx, dx} = r["px"]; {by, dy} = r["py"]; gB = GCD[bx, by]; gD = GCD[dx, dy];
   u2 = bx/gB; w2 = by/gB; w1 = dx/gD; u1 = dy/gD;
   u1 u2 == u[r] && w1 w2 == w[r] && u2 == GCD[bx, u[r]] && w1 == GCD[dx, w[r]] && w2 == GCD[by, w[r]] && u1 == GCD[dy, u[r]] && r["q"] == 2 u2 w2 gB + (u1 u2 + w1 w2) gD];
Print["Prop. 2 (types, denominator formula): ", AllTrue[pts, chk2]];
lam[l_][{bb_, dd_}] := IntegerExponent[dd, l] - IntegerExponent[bb, l];
strat[l_][{bb_, dd_}] := Which[Divisible[bb, l], "inf", Divisible[dd, l], "one", Divisible[bb + dd, l], "zero", True, "star"];
psi[l_][{bb_, dd_}] := Mod[dd PowerMod[bb, -1, l], l];
chk3[l_][r_] := Module[{sx = strat[l][r["px"]], sy = strat[l][r["py"]], v = IntegerExponent[u[r], l] - IntegerExponent[w[r], l]},
   lam[l][r["py"]] == lam[l][r["px"]] + v && ! (sx == "zero" && sy == "zero") &&
    If[Divisible[u[r] - w[r], l], sx =!= "zero" && sy =!= "zero" && (sx =!= "star" || (sy == "star" && psi[l][r["px"]] == psi[l][r["py"]])), True] &&
    If[v == 0 && MemberQ[{"zero", "star"}, sx], Mod[w[r] psi[l][r["py"]] - u[r] psi[l][r["px"]], l] == 0, True] &&
    If[sx == "zero", (l - 1) r["px"][[2]] >= r["px"][[1]], True] && If[sy == "zero", (l - 1) r["py"][[2]] >= r["py"][[1]], True]];
Do[Print["Prop. 3 at l = ", l, " (balance, no (zero,zero), l | u - w, residues, size of zero stratum): ", AllTrue[pts, chk3[l]]], {l, {3, 5, 7, 11, 13}}];
chk4[r_] := Module[{lx = lam[2][r["px"]], ly = lam[2][r["py"]], v = IntegerExponent[u[r], 2] - IntegerExponent[w[r], 2]},
   ly == lx + v && ! (lx >= 0 && ly >= 0) && If[lx >= 0, r["par"][[1]] == "e", True] && If[ly >= 0, r["par"][[2]] == "e", True] && r["par"] =!= {"e", "e"} &&
    If[v == 0, lx < 0, True] && If[r["par"] == {"o", "o"}, lx < 0 && ly < 0, True]];
Print["Prop. 4 at 2 (balance, lambda >= 0 implies even, not both, equal depth for odd/odd c): ", AllTrue[pts, chk4]];
(* ---- hypotheses on the non-integer lines; the integer lines are printed for comparison ---- *)
non = Select[pts, ! IntegerQ[#c] &]; int = Select[pts, IntegerQ[#c] &];
Print["non-integer lines: ", Length[non], " points on ", Length@Union[#c & /@ non], " lines; integer lines: ", Length[int], " points on ", Length@Union[#c & /@ int], " lines"];
cnt[l_, sel_] := With[{cc = Counts[{strat[l][#px], strat[l][#py]} & /@ sel]}, With[{diag = Lookup[cc, Key[{"inf", "inf"}], 0] + Lookup[cc, Key[{"one", "one"}], 0]},
    {N@Lookup[cc, Key[{"star", "star"}], 0]/diag, N[Lookup[cc, Key[{"star", "zero"}], 0] + Lookup[cc, Key[{"zero", "star"}], 0]]/diag, Length[sel], Length@Union[#c & /@ sel]}]];
report[set_, name_] := Do[With[{sp = cnt[l, Select[set, Divisible[u[#] - w[#], l] &]], ge = cnt[l, Select[set, ! Divisible[u[#] w[#] (u[#] - w[#]), l] &]]},
    Print["  ", name, " l = ", l, ": special ", sp[[3]], " points/", sp[[4]], " lines, generic ", ge[[3]], "/", ge[[4]], "; (star,star)/diag special ", Round[sp[[1]], .001], ", generic ", Round[ge[[1]], .001],
     ", cross/diag generic ", Round[ge[[2]], .001], ";  rho_l = ", If[ge[[1]] > 0, Round[sp[[1]]/ge[[1]], .001], "-"], " (P^1 count ", If[l > 3, N[(l - 2)/(l - 3), 4], "-"], ");  R_l = ", Round[(1 + sp[[1]])/(1 + ge[[1]] + ge[[2]]), .001],
     ";  t = ", Round[If[l > 3, (l - 3) ge[[2]]/ge[[1]], ge[[2]]/sp[[1]]], .01]]], {l, {3, 5, 7, 11, 13}}];
Print["H62 (rho_5 in [1.3, 1.7] and rho_7 in [1.12, 1.40]; falsified if rho_5 outside [1.2, 1.8] or rho_7 outside [1.05, 1.5]) and"];
Print["H63 (R_5, R_7 in [0.92, 1.03] and R_3 in [1.00, 1.12]; falsified if R_5 >= 1.06 or R_7 >= 1.05 or R_3 >= 1.15 or R_3 < 0.95):"];
report[non, "non-integer"]; report[int, "integer (in sample)"];
share[sel_] := If[sel === {}, "-", {Length[sel], Length@Union[#c & /@ sel], Round[N@Count[sel, x_ /; x["par"] == {"o", "o"}]/Length[sel], .001]}];
Print["H64 odd-odd share on non-integer lines with w odd, by v_2(u) (predicted 0.40, 0.38, 0.33, 0.26, 0.18; confirmed if share(v >= 3) <= 0.30 and share(0) - share(v >= 3) >= 0.08; falsified if share(v >= 3) >= share(0) - 0.03):"];
Do[Print["  v = ", v, ": {points, lines, share} = ", share[Select[non, OddQ[w[#]] && IntegerExponent[u[#], 2] == v &]]], {v, 0, 4}];
Print["  v >= 3: ", share[Select[non, OddQ[w[#]] && IntegerExponent[u[#], 2] >= 3 &]]];
Print["  reported only, w even, by v_2(w) = 1, 2, 3: ", Table[share[Select[non, IntegerExponent[w[#], 2] == v &]], {v, 1, 3}]];
Print["  integer lines by v_2(c) = 0..4 (in sample): ", Table[share[Select[int, IntegerExponent[#c, 2] == v &]], {v, 0, 4}]];
(* descriptive: stratum pairs on lines with l || w and l || u (non-integer lines) *)
Do[Print["  l = ", l, " exactly dividing w: ", Reverse@SortBy[Normal@Counts[{strat[l][#px], strat[l][#py]} & /@ Select[non, IntegerExponent[w[#], l] == 1 &]], Last],
   ";  exactly dividing u: ", Reverse@SortBy[Normal@Counts[{strat[l][#px], strat[l][#py]} & /@ Select[non, IntegerExponent[u[#], l] == 1 &]], Last]], {l, {3, 5, 7}}];
