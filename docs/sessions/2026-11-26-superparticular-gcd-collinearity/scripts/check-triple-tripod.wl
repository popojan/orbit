PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
med = SuperparticularMedian; T = SuperparticularAddress; G = SuperparticularGCD;
F[n_] := IntegerExponent[T[n], 2];
(* 1. F(n) >= log_3 n, sgcd lower bound *)
Print["1a. F(n) >= Log[3,n] for n<=20000: ", AllTrue[Range[2, 20000], F[#] >= Log[3, #] &]];
pairs = Select[Flatten[Table[{k, b}, {b, 2, 300}, {k, 2, b - 1}], 1], CoprimeQ @@ # &];
vals = {#[[1]], #[[2]], G @@ #} & /@ pairs;
Print["1b. sgcd >= 2^min(F) >= min^(log2/log3), coprime 2<=k<b<=300: ", AllTrue[vals, #[[3]] >= 2^Min[F[#[[1]]], F[#[[2]]]] && 3^Min[F[#[[1]]], F[#[[2]]]] >= #[[1]] &]];
ex = N[Log[#[[3]]]/Log[#[[1]]]] & /@ vals;
Print["   exponent log(sgcd)/log(min): min ", Min[ex], " at ", vals[[First@Ordering[ex, 1]]], "; quartiles ", Quantile[ex, {1/4, 1/2, 3/4}], "; mean ", Mean[ex]];
big = Select[vals, #[[1]] >= 100 &]; exb = N[Log[#[[3]]]/Log[#[[1]]]] & /@ big;
Print["   for k>=100: quartiles ", Quantile[exb, {1/4, 1/2, 3/4}], " mean ", Mean[exb], "; mean F(n)/log n for n in 1000..20000: ", N@Mean[F[#]/Log[#] & /@ Range[1000, 20000]]];
(* 2. tripod: (alpha,beta,gamma) = (k,b,q)/mu pairwise sign-orthogonal; a = alpha/gamma, g = 1/gamma; injective *)
fs = Select[FareySequence[120], 0 < # < 1 &];
trip[a_] := With[{k = Numerator[a], q = Denominator[a]}, With[{mu = med[k, q - k, q]}, {k, q - k, q}/mu]];
orth[r_, s_] := With[{u = T[r], v = T[s]}, CoprimeQ[Numerator[u], Numerator[v]] && CoprimeQ[Denominator[u], Denominator[v]]];
tr = trip /@ fs;
Print["2. pairwise orthogonal: ", AllTrue[tr, orth[#[[1]], #[[2]]] && orth[#[[1]], #[[3]]] && orth[#[[2]], #[[3]]] &], "; g = 1/gamma: ", AllTrue[Transpose[{fs, tr}], med[#[[1]], 1 - #[[1]], 1] == 1/#[[2, 3]] &], "; injective: ", DuplicateFreeQ[tr[[All, {1, 2}]]]];
(* 3. no cancellation: S <=> T(q/k) = T(q/b) T(b/k) with XY', X'Y coprime *)
(* 4. divisor family for primes: b = (p-1)/d in K_p <=> e_r(k) <= e_r(b) for all r with e_r(d) > 0, k = p - b *)
coords[n_] := Association[Rule @@@ FactorInteger[T[n]]];
ec[n_, r_] := Lookup[coords[n], r, 0];
pred[k_, q_] := med[k, q - k, q] == q - k;
ok = True; cntDiv = 0; cntAll = 0; cntBelow = 0;
Do[With[{n = p - 1}, Do[With[{b = n/d, k = p - n/d},
     If[d > 1, If[pred[k, p] =!= AllTrue[Keys[coords[d]], ec[k, #] <= ec[b, #] &], ok = False]]], {d, Divisors[n]}];
   Do[If[pred[p - b, p], cntAll++; If[Divisible[n, b], cntDiv++]; If[G[b, n] == b, cntBelow++]], {b, 1, n}]], {p, Prime[Range[2, 100]]}];
Print["4. divisor-family criterion holds (odd p <= 541): ", ok, "; of ", cntAll, " elements of K_p: b | p-1: ", cntDiv, ", b below p-1 in the lattice: ", cntBelow];
(* 5. legs of the tripod: rank of mu relative to rank of q *)
rank[r_] := If[r == 1, 0, Total[Abs[FactorInteger[T[r]][[All, 2]]]]];
f2 = Select[FareySequence[200], 0 < # < 1/2 &];
legs = With[{t = trip[#]}, rank /@ t] & /@ f2;
Print["5. mean legs (d(k,mu), d(b,mu), d(q,mu)) over a<1/2 in F_200: ", N[Mean[legs]], "; share with shortest leg at q: ", N@Mean[Boole[#[[3]] <= Min[#[[1]], #[[2]]]] & /@ legs]];
Print["   mean log(mu)/log(q): ", N@Mean[With[{k = Numerator[#], q = Denominator[#]}, Log[med[k, q - k, q]]/Log[q]] & /@ f2], "; mean log(k^b)/log(k) (k>=20): ", N@Mean[With[{k = Numerator[#], q = Denominator[#]}, Log[G[k, q - k]]/Log[k]] & /@ Select[f2, Numerator[#] >= 20 &]]];
