(* Write each step as remainder 1/m -> term 1/(m+a) -> remainder a/(m(m+a)), unit iff a | m^2.
   Prints a_k (or "-" when the remainder before the step is not a unit fraction). *)

limitAlpha[M_Integer, steps_Integer, alpha_] := Module[{ds = Divisors[M], R = 1, out = {}, rs = {1}, c, best},
  Do[
    c = Table[With[{q = 1/(d R)}, With[{z = If[IntegerQ[q], q + 1, Ceiling[q]]}, {z R - 1/d, z, d}]], {d, ds}];
    c = Select[c, #[[1]] > 0 && FreeQ[out, #[[2]] #[[3]]] &];
    best = First @ SortBy[c, {Round[N[Log[#[[1]]] - alpha Log[#[[2]]], 60], 10^-40] &,
       N[-#[[2]]^(1 - alpha), 40] &, -#[[3]] &}];
    AppendTo[out, best[[2]] best[[3]]];
    R = best[[1]]/best[[2]]; AppendTo[rs, R],
    {steps}];
  {out, rs}]
steps[name_, M_, alpha_, n_] := Module[{o, rs, a},
  {o, rs} = limitAlpha[M, n, alpha];
  a = Table[If[Numerator[rs[[k]]] == 1, o[[k]] - Denominator[rs[[k]]], "-"], {k, n}];
  Print[name, " alpha=", alpha, "  a_k: ", a];
  Print["   a_k | m_k^2: ", Table[If[IntegerQ[a[[k]]], Divisible[Denominator[rs[[k]]]^2, a[[k]]], "-"], {k, n}],
   "   bits(D_k): ", IntegerLength[#, 2] & /@ o]];
steps["p8#", Times @@ Prime[Range[8]], 0, 12];
steps["p8#", Times @@ Prime[Range[8]], 1/2, 12];
steps["p4#", Times @@ Prime[Range[4]], 0, 12];
steps["p6#", Times @@ Prime[Range[6]], 0, 12];
steps["12!", 12!, 0, 10];
steps["53#", Times @@ Prime[Range[16]], 0, 9];
steps["53#", Times @@ Prime[Range[16]], 1/2, 9];
