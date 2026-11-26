(* Pre-registered probe 11a (lines-null-and-diamonds.md, section 3): multiplicative structure of the Farey truncation (H59)
   and descriptive ray statistics of the meet chart *)
PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
nmax = 1600;
(* coordinates of integers by complete additivity: e(n) = e(n/p) + delta_p + e(p - 1) *)
cs = ConstantArray[<||>, nmax];
Do[With[{p = FactorInteger[m][[1, 1]]}, cs[[m]] = Merge[{cs[[m/p]], <|p -> 1|>, cs[[p - 1]]}, Total]], {m, 2, nmax}];
Print["coordinates agree with the paclet on n <= 300: ", AllTrue[Range[2, 300], KeySort[cs[[#]]] === KeySort[SuperparticularCoordinates[#]] &]];
sg[k_, b_] := With[{c1 = cs[[k]], c2 = cs[[b]]}, Times @@ KeyValueMap[(#1/(#1 - 1))^Min[#2, Lookup[c2, #1, 0]] &, KeyIntersection[{c1, c2}][[1]]]];
below[b_, a_] := AllTrue[Normal@cs[[b]], #[[2]] <= Lookup[cs[[a]], #[[1]], 0] &];
(* x = k/sgcd(k, q - k) over the half a < 1/2 *)
xs[n_] := Flatten@Table[If[CoprimeQ[k, q], k/sg[k, q - k], Nothing], {q, 3, n}, {k, 1, Ceiling[q/2] - 1}];
ys[n_] := Flatten@Table[If[CoprimeQ[k, q], (q - k)/sg[k, q - k], Nothing], {q, 3, n}, {k, 1, Ceiling[q/2] - 1}];
energy[s_] := Total[Values[Counts[Flatten@Outer[Times, s, s]]]^2];
Print["--- H59: X_N = distinct x over the whole chart (both halves); comparator {1..|X_N|} ---"];
Do[Module[{set = Union[xs[n], ys[n], {1}], m, pr, comp},
   m = Length@set; pr = Length@Union@Flatten@Outer[Times, set, set]; comp = Length@Union@Flatten@Outer[Times, Range[m], Range[m]];
   Print["N=", n, ": |X|=", m, "  |X.X|=", pr, "  |X.X|/|X|^2=", N[pr/m^2], "  (integers 1..|X|: ", N[comp/m^2], ")  doubling K=", N[pr/m],
    "  E_mult/|X|^2=", N[energy[set]/m^2], " (integers: ", N[energy[Range[m]]/m^2], ")"]], {n, {100, 140}}];
Print["--- descriptive: rays through (0,0) in the half a < 1/2; A(H) = #{x in the monoid, numerator <= H} ---"];
acount[h_] := Sum[Boole[CoprimeQ[a, b] && below[b, a]], {a, 1, h}, {b, 1, a}];
Do[Module[{x = xs[n], t},
   t = Sort[Values@Counts[x], Greater];
   Print["N=", n, ": points(a<1/2) ", Length@x, "  rays ", Length@t, "  rays/N ", N[Length@t/n], "  A(N/2) ", acount[Floor[n/2]],
    "  share of points on the heaviest 1, 5, 20 rays: ", N@Round[{t[[1]], Total@Take[t, UpTo[5]], Total@Take[t, UpTo[20]]}/Length[x], .001],
    "  pair share of the heaviest ray: ", N@Round[Binomial[t[[1]], 2]/Binomial[Length@x, 2], .0001]]], {n, {100, 200, 400, 800, 1600}}];
