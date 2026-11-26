(* Integer path a -> a - g(a, a + d), README section 8 *)
PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
co = SuperparticularCoordinates;
sg[a_, b_] := With[{ea = co[a], eb = co[b]}, Times @@ KeyValueMap[(#1/(#1 - 1))^Min[#2, Lookup[eb, #1, 0]] &, ea]];
steps[a_, d_] := Module[{x = a, s = {}}, While[x > 0, With[{g = sg[x, x + d]}, AppendTo[s, g]; x -= g]]; s];
(* H13 *)
pred[a_, d_] := a == 1 || (Divisible[a, d] && PrimeQ[a/d + 1]);
cex = Select[Tuples[{Range[300], Range[100]}], (sg[#[[1]], Total@#] == #[[1]]) =!= pred @@ # &];
Print["H13 counterexamples (a, d), a<=300, d<=100: ", Length@cex, "  first ", Take[cex, UpTo[15]]];
Print["  of which L=1 but not predicted: ", Count[cex, x_ /; sg[x[[1]], Total@x] == x[[1]]], "; predicted but L>1: ", Count[cex, x_ /; sg[x[[1]], Total@x] != x[[1]]]];
(* H14 *)
all = Flatten[steps[#, 1] & /@ Range[3000]];
sm[k_] := N@Count[all, g_ /; g == 1 || FactorInteger[g][[-1, 1]] <= k]/Length@all;
Print["H14 steps ", Length@all, ": 3-smooth ", sm[3], "  5-smooth ", sm[5], "  7-smooth ", sm[7], "  powers of 2 ", N@Count[all, g_ /; g == 2^IntegerExponent[g, 2]]/Length@all];
Print["L(a,1), a = 5..45: ", StringRiffle[ToString /@ (Length@steps[#, 1] & /@ Range[5, 45]), ","]];
