(* 14: H15b — tuned seeds with the other two cosine steps. *)
diagSin[x_] := (Sin[x] + Cos[x])/Sqrt[2];
steps = <|"1-2s^2" -> ({2 #1 #2, 1 - 2 #1^2} &), "c^2-s^2" -> ({2 #1 #2, #2^2 - #1^2} &), "2c^2-1" -> ({2 #1 #2, 2 #2^2 - 1} &)|>;
seeds = <|"linear" -> {t, 1}, "tuned quadratic" -> {t, 1 - 2 t^2/3}, "Taylor cubic" -> {t - t^3/6, 1 - t^2/2}, "tuned cubic" -> {t + (-35 + Sqrt[1045])/15 t^3, 1 + (25 - Sqrt[1045])/15 t^2}|>;
grid = Table[N[3 (2 k/600 - 1), 50], {k, 0, 600}];
run[seed_, step_, x0_, m_] := Module[{sc = seed /. t -> x0/2^(m - 1)}, Do[sc = step @@ sc, {m - 1}]; sc];
maxErr[seed_, step_, m_] := Max[Table[Abs[Total[run[seed, step, x0, m]]/Sqrt[2] - diagSin[x0]], {x0, grid}]];
Do[Do[Module[{errs = Table[maxErr[seeds[sd], steps[st], m], {m, 5, 10}]},
  Print[sd, " + ", st, ":  errors m=5..10 ", N[errs, 3], "   ratios ", N[Ratios[errs]^-1, 3]]], {st, Keys[steps]}], {sd, Keys[seeds]}];
