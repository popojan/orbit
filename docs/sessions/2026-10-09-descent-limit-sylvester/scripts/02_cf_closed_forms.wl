(* egypt's CF modes on n/(n+1). Needs the egypt binary (branch divisor-descent or main). *)
egypt = "/home/jan/github/egypt/target/release/egypt";
run[args_List] := ToExpression /@ StringSplit[StringSplit[RunProcess[Join[{egypt}, args], "StandardOutput"], "\n"], "\t"];

(* H5: raw CF tuple and the unbisected expansion *)
Do[Print["n=", n, "  raw: ", run[{"--raw", ToString[n], ToString[n + 1]}],
   "  unbisected = k(k+1), k=1..n: ", run[{"-l", ToString[n + 1], ToString[n], ToString[n + 1]}][[All, 2]] == Table[k (k + 1), {k, n}]],
  {n, {1, 2, 5, 10, 100, 1000}}];

(* H6: leading powers of two under -l 2 *)
Do[Module[{d = run[{"-l", "2", ToString[n], ToString[n + 1]}][[All, 2]], j},
   j = LengthWhile[Range[Length[d]], d[[#]] == 2^# &];
   Print["n=10^", Log10[n], "  -l 2: ", j, " leading powers of two, then ", Take[d, {j + 1, Min[j + 3, Length[d]]}], "  (", Length[d], " terms)"]],
  {n, 10^Range[1, 30]}];
