(* superparticular-gcd.md §3: H1 Sum_{d <= n (Pratt order)} d/rad(d) == n, i.e. g(n) = n/rad(n), for 41 <= n <= 2000 *)
PacletDirectoryLoad["/home/jan/github/orbit"]; Needs["Orbit`"];
T = SuperparticularAddress;
tt = T /@ Range[2000];
rad[n_] := Times @@ FactorInteger[n][[All, 1]]; rad[1] = 1;
bad = Select[Range[41, 2000], Function[n, Total[(#/rad[#]) & /@ Select[Range[n], Divisible[tt[[n]], tt[[#]]] &]] != n]];
Print["H1 failures in 41..2000: ", bad];
Print["sizes of the down-sets D(n) for n = 100, 1000, 2000: ", Count[Range[#], d_ /; Divisible[tt[[#]], tt[[d]]]] & /@ {100, 1000, 2000}];
