PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
rep[r_, m_] := SuperparticularRepresentation[r, Method -> m];
nested[list_] := And @@ (SubsetQ[#2, #1] & @@@ Partition[list, 2, 1]);  (* multiset containment *)
msub[a_, b_] := And @@ (Count[b, #] >= Count[a, #] & /@ Union[a]);
nestedMS[list_] := And @@ (msub @@@ Partition[list, 2, 1]);
x = Pi;
dy = Table[Floor[x 2^k]/2^k, {k, 0, 30}];               (* binary truncations *)
cv = Select[Convergents[x, 12], # < x &];                 (* lower convergents *)
Print["binary truncations nested:  TwoAdic ", nestedMS[rep[#, "TwoAdic"] & /@ dy], "   ParityDescent ", nestedMS[rep[#, "ParityDescent"] & /@ dy]];
Print["lower convergents nested:   TwoAdic ", nestedMS[rep[#, "TwoAdic"] & /@ cv], "   ParityDescent ", nestedMS[rep[#, "ParityDescent"] & /@ cv]];
(* binary-product formula: digits 2 Floor[x 2^(j-1)] for each 1-bit j >= 1 *)
bits = Table[Floor[x 2^j] - 2 Floor[x 2^(j - 1)], {j, 1, 30}];
newd = Table[If[bits[[j]] == 1, 2 Floor[x 2^(j - 1)], Nothing], {j, 1, 30}];
Print["TwoAdic(dyadic x_30) = TwoAdic(3) + {2 Floor[x 2^(j-1)] : bit j = 1}: ",
  Sort[rep[Last[dy], "TwoAdic"]] == Sort[Join[rep[3, "TwoAdic"], newd]]];
Print["first new digits: ", Take[newd, 6], "   product error after 30 bits: ", N[x - 3 Times @@ (1 + 1/newd), 5]];
(* Stern-Brocot left-ancestor chain of lower convergents *)
sbDigits[r_] := Module[{p = Numerator[r], q = Denominator[r], out = {}, qq, pp},
  While[{p, q} != {1, 1}, qq = If[q > 1, PowerMod[p, -1, q], 1]; pp = (p qq - 1)/q; AppendTo[out, pp q]; {p, q} = {pp, qq}]; out];
Print["SB left-ancestor chains of lower convergents nested: ", nestedMS[sbDigits /@ cv], "  lengths ", Length /@ (sbDigits /@ cv)];
