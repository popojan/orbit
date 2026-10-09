(* Lock-in: once the remainder is 1/m - eps with M | m, every d | M gives h = 1/m, the eps part picks
   d = 1 (largest z), the term is m+1 and the new m(m+1) is again divisible by M: Sylvester's recurrence
   D' = D^2 - D + 1 from then on. Find the lock-in step and the Aho-Sloane constant
   theta = lim (D_{k+j} - 1/2)^(2^-j), so that D_{k+j} = Floor[theta^(2^j) + 1/2]. min-h rule (alpha = 0). *)
lockIn[M_Integer, cap_Integer] := Module[{ds = Divisors[M], R = 1, out = {}, c, best, k = None},
  Do[
    If[Numerator[R] == 1 && Divisible[Denominator[R], M], k = i; Break[]];
    c = Table[With[{q = 1/(d R)}, With[{z = If[IntegerQ[q], q + 1, Ceiling[q]]}, {z R - 1/d, z, d}]], {d, ds}];
    c = Select[c, #[[1]] > 0 && FreeQ[out, #[[2]] #[[3]]] &];
    best = First @ SortBy[c, {#[[1]] &, -#[[2]] &, -#[[3]] &}];
    AppendTo[out, best[[2]] best[[3]]];
    R = best[[1]]/best[[2]],
    {i, cap}];
  {k, out, R}]

Do[Module[{name = First[mm], M = Last[mm], k, out, R, m, tail, theta},
   {k, out, R} = lockIn[M, 13];
   If[k === None,
    Print[name, ": no lock-in within ", Length[out], " terms; bits(D_k) = ", IntegerLength[#, 2] & /@ out],
    m = Denominator[R];
    tail = NestList[#^2 - # + 1 &, m + 1, 8];
    theta = N[(tail[[-1]] - 1/2)^(2^-8), 2 IntegerLength[tail[[-1]]]];
    Print[name, ": locked after ", k - 1, " terms ", out, ", m = ", m, " = ", m/M, " M; then D' = D^2 - D + 1 from ", m + 1,
     ";  theta = ", N[theta, 25], ",  Floor[theta^(2^j) + 1/2] == tail for j = 0..7: ",
     Table[Floor[theta^(2^j) + 1/2], {j, 0, 7}] == Most[tail]]]],
  {mm, {{"p4#", Times @@ Prime[Range[4]]}, {"p6#", Times @@ Prime[Range[6]]}, {"p8#", Times @@ Prime[Range[8]]},
    {"p10#", Times @@ Prime[Range[10]]}, {"p12#", Times @@ Prime[Range[12]]}, {"12!", 12!}, {"lcm(1..30)", LCM @@ Range[30]},
    {"2", 2}, {"6", 6}, {"53#", Times @@ Prime[Range[16]]}}}];
theta1 = N[(Nest[#^2 - # + 1 &, 2, 8] - 1/2)^(2^-8), 400];
Print["Sylvester from 2: theta = ", N[theta1, 25], " = E^2 with Vardi's E = ", N[Sqrt[theta1], 20]];
