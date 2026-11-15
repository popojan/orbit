(* C1: m^k | lcm(1..m+1)  <=>  m^k | lcm(1..m), and the k = 2 list is A051283.
   Run: wolframscript -file 00_shift_is_cosmetic.wl *)
L[n_] := LCM @@ Range[n];
ppart[n_] := Max[#[[1]]^#[[2]] & /@ FactorInteger[n]];
Do[
  a = Select[Range[2, 3000], Divisible[L[#], #^k] &];
  b = Select[Range[2, 3000], Divisible[L[# + 1], #^k] &];
  c = Select[Range[2, 3000], ppart[#]^k < # &];
  Print["k=", k, "  unshifted===shifted: ", a === b, "  ===(ppart^k<n): ", a === c,
    "  count ", Length[a], "  first ", Take[a, UpTo[12]]],
  {k, 2, 4}];
