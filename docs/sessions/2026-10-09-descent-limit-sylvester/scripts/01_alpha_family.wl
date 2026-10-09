(* Limit descent of 1 - eps over the divisors d of M with score h/z^alpha (h normalised: z R - 1/d,
   z = Ceiling[1/(d R)], +1 when 1/(d R) is an integer). Keys: score (rounded to 40 digits so equal
   values tie), then the eps part of the score (-z^(1-alpha), smaller first), then larger d.
   alpha = 0 is egypt's --descent rule; alpha = 1 is "smallest new remainder". *)
limitAlpha[M_Integer, steps_Integer, alpha_] := Module[{ds = Divisors[M], R = 1, out = {}, rs = {}, c, best},
  Do[
    c = Table[With[{q = 1/(d R)}, With[{z = If[IntegerQ[q], q + 1, Ceiling[q]]}, {z R - 1/d, z, d}]], {d, ds}];
    c = Select[c, #[[1]] > 0 && FreeQ[out, #[[2]] #[[3]]] &];
    best = First @ SortBy[c, {Round[N[Log[#[[1]]] - alpha Log[#[[2]]], 60], 10^-40] &,
       N[-#[[2]]^(1 - alpha), 40] &, -#[[3]] &}];
    AppendTo[out, best[[2]] best[[3]]];
    R = best[[1]]/best[[2]]; AppendTo[rs, R],
    {steps}];
  {out, rs}]

sylvester = NestList[#^2 - # + 1 &, 2, 7];
report[name_, M_, alphas_, steps_] := Do[
   Module[{o, rs, k, unit},
    {o, rs} = limitAlpha[M, steps, a];
    k = LengthWhile[Range[steps], o[[#]] == sylvester[[#]] &];
    unit = Count[Numerator /@ rs[[k + 1 ;;]], 1];
    Print[name, "  alpha=", a, "  agrees with Sylvester: ", k, " terms;  unit-fraction remainders after leaving: ",
     unit, "/", steps - k, "  ", o]],
   {a, alphas}];

Print["Sylvester: ", sylvester];
report["p8#", Times @@ Prime[Range[8]], {-1, 0, 1/5, 1/2, 9/10, 99/100, 1, 3/2, 2, 4}, 8];
report["53#", Times @@ Prime[Range[16]],
  {-1, 0, 1/5, 3/10, 33/100, 37/100, 39/100, 1/2, 7/10, 9/10, 95/100, 98/100, 99/100, 995/1000, 999/1000, 1, 3/2, 2, 4}, 8];
