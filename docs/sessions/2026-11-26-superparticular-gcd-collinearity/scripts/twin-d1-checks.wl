(* D1 of twin-control.md: each classified statement checked once in the three systems, to try to refute it.
   No quantity of the pre-registered comparison D2 is computed here (ranges: integers <= 300, F_60, n <= 20000). *)
Get[FileNameJoin[{DirectoryName[$InputFileName], "twin-lib.wl"}]];
systems = {"pratt", "twin", "rand"};
pr[x__] := Print[x];
SeedRandom[11]; rs = Table[RandomInteger[{1, 3000}]/RandomInteger[{1, 3000}], {300}];
pairs = Select[Tuples[Range[2, 200], 2], #[[1]] < #[[2]] &];
pr["(a) homogeneity, median = join of meets = abc/(meet join) on random rationals: ", Table[s -> And[
     AllTrue[Partition[rs, 3], meet[s, #[[3]] #[[1]], #[[3]] #[[2]]] == #[[3]] meet[s, #[[1]], #[[2]]] &],
     AllTrue[Partition[rs, 3], med[s, ##] == join[s, meet[s, #1, #2], meet[s, #2, #3], meet[s, #1, #3]] & @@ # &]], {s, systems}]];
pr["(a') r meet s <= min(r, s) as real numbers: ", Table[s -> AllTrue[Partition[rs, 2], meet[s, ##] <= Min[##] & @@ # &], {s, systems}]];
Do[Module[{ms = meet[s, ##] & @@@ pairs, js = join[s, ##] & @@@ pairs, bad},
   pr["(b) ", s, ": integers 1..300 with all coordinates >= 0: ", Count[Range[300], n_ /; AllTrue[Values@coordsOf[s, n], # >= 0 &]], " of 300",
    "; meets of 2 <= a < b <= 200 integral: ", Count[ms, _Integer], " of ", Length@pairs, "; joins integral: ", Count[js, _Integer],
    "; gcd | meet: ", Count[MapThread[IntegerQ[#2/GCD @@ #1] &, {pairs, ms}], True], "; smallest meet: ", Min[ms],
    "; first non-integral meet: ", SelectFirst[Transpose[{pairs, ms}], ! IntegerQ[#[[2]]] &, "none"]];
   bad = Select[Transpose[{pairs, ms}], (#[[2]] == GCD @@ #[[1]]) =!= (Divisible[#[[1, 2]], #[[1, 1]]]) &];
   pr["    meet == gcd <=> a | b: exceptions ", Length@bad, " ", Take[bad, UpTo[3]], "; min e_2 over 2..300: ", Min[Lookup[coordsOf[s, #], 2, 0] & /@ Range[2, 300]]]], {s, systems}];
pr["(b) twin: 2 meet 5 = ", meet["twin", 2, 5], ", 2 join 5 = ", join["twin", 2, 5], ", 2 meet 625 = ", meet["twin", 2, 625], ", 2 join 625 = ", join["twin", 2, 625],
  "; integers n <= 300 below 5: ", Select[Range[300], leq["twin", #, 5] &], "; common lower bounds of 2 and 5 among 1..10: ", Select[Range[10], leq["twin", #, 2] && leq["twin", #, 5] &]];
pr["(b) twin: sign pattern of integer coordinates (e_2, e_3 > 0, e_p <= 0 for p >= 5), n = 2..20000: ",
  AllTrue[Range[2, 20000], With[{c = coordsOf["twin", #]}, c[2] > 0 && c[3] > 0 && AllTrue[Values@KeyDrop[c, {2, 3}], # < 0 &]] &]];
(* (c) chart: m <= min(a, 1 - a); parametrisation T(k/b) = X/Y, a = f(X)/(f(X)+f(Y)), m = 1/(f(X)+f(Y)); m below g *)
far = Select[FareySequence[60], 0 < # < 1 &];
Do[pr["(c) ", s, " on F_60: m <= min(a, 1-a): ", AllTrue[far, meet[s, #, 1 - #] <= Min[#, 1 - #] &],
   "; parametrisation: ", AllTrue[far, With[{t = addr[s, #/(1 - #)]}, With[{x = fT[s, Numerator@t], y = fT[s, Denominator@t]}, x/(x + y) == # && 1/(x + y) == meet[s, #, 1 - #]]] &],
   "; m below g = med(a, 1-a, 1): ", AllTrue[far, leq[s, meet[s, #, 1 - #], med[s, #, 1 - #, 1]] &],
   "; q*m integral: ", Count[far, a_ /; IntegerQ[Denominator[a] meet[s, a, 1 - a]]], " of ", Length@far,
   "; q*join integral: ", Count[far, a_ /; IntegerQ[Denominator[a] join[s, a, 1 - a]]], "; q*g integral: ", Count[far, a_ /; IntegerQ[Denominator[a] med[s, a, 1 - a, 1]]]], {s, systems}];
(* (d) consecutive integers, unit fractions on the three sides *)
Do[pr["(d) ", s, ": n <= 6000 with n below n+1: ", With[{l = Select[Range[6000], leq[s, #, # + 1] &]}, {Length@l, Take[l, UpTo[14]],
     "all n+1 prime" -> AllTrue[l, PrimeQ[# + 1] &], "all n prime or 1" -> AllTrue[l, # == 1 || PrimeQ[#] &], "primes <= 6000" -> PrimePi[6000]}]], {s, systems}];
pr["(d) rand: primes p <= 6001 with n_p = p - 1: ", Length@Select[Prime[Range[PrimePi[6001]]], sysReg["rand"]["n"][#] == # - 1 &]];
Do[pr["(d) ", s, ": q <= 300 with 1/q on the side g = 1-a: ", Select[Range[2, 300], betweenQ[s, 1, # - 1, #] &] /. l_List /; Length[l] > 30 :> {Length@l, "all prime" -> AllTrue[l, PrimeQ]},
   ";  on g = 1 (q between 1 and q-1): ", Select[Range[2, 300], betweenQ[s, 1, #, # - 1] &] /. l_List /; Length[l] > 40 :> {Length@l, "all q-1 prime" -> AllTrue[l, PrimeQ[# - 1] &]},
   ";  on g = a: ", Select[Range[2, 300], betweenQ[s, # - 1, 1, #] &]], {s, systems}];
pr["(d) twin: g(1/(p+1)) = 1 for all primes 5 <= p <= 300: ", AllTrue[Prime[Range[3, PrimePi[300]]], betweenQ["twin", 1, # + 1, #] &]];
(* (e) rigidity: number of distinct admissible arrangements of the values of a class, by backtracking *)
arrCount[adm_, vs_] := Module[{n = Length@vs, rec}, rec[pos_, left_] := If[pos > n, 1, Total[rec[pos + 1, DeleteCases[left, #, {1}, 1]] & /@ Select[DeleteDuplicates[left], adm[pos, #] &]]]; rec[1, vs]];
Do[pr["(e) ", s, ": classes q = 7, 9, 11, 13, 16: number of distinct arrangements of the values with value below k and below q-k: ",
   Table[With[{ks = Select[Range[q - 1], CoprimeQ[#, q] &]}, With[{vs = meet[s, #, q - #] & /@ ks},
      arrCount[Function[{ii, vv}, leq[s, vv, ks[[ii]]] && leq[s, vv, q - ks[[ii]]]], vs]]], {q, {7, 9, 11, 13, 16}}]], {s, systems}];
(* (f) numerators and denominators of f(n); general L1; twin pencil; 2-adic lemma *)
Do[pr["(f) ", s, ": n <= 3000: numerator of f(n) divides n: ", AllTrue[Range[3000], Divisible[#, Numerator@fT[s, #]] &], "; denominator of f(n) divides n: ", AllTrue[Range[3000], Divisible[#, Denominator@fT[s, #]] &]], {s, systems}];
Do[pr["(f) ", s, " on F_60: k meet b = lcm(B_X, B_Y)/gcd(A_X, A_Y) and k join b = lcm(A_X, A_Y)/gcd(B_X, B_Y): ",
   AllTrue[far, With[{k = Numerator@#, b = Denominator@# - Numerator@#, t = addr[s, #/(1 - #)]}, With[{x = fT[s, Numerator@t], y = fT[s, Denominator@t]},
       meet[s, k, b] == LCM[Denominator@x, Denominator@y]/GCD[Numerator@x, Numerator@y] && join[s, k, b] == LCM[Numerator@x, Numerator@y]/GCD[Denominator@x, Denominator@y]]] &]], {s, systems}];
pr["(f) twin, all points of F_60 off the forced lines: B_X | u and B_Y | w for c = psi(Y)/psi(X) = u/w: ",
  AllTrue[far, With[{t = addr["twin", #/(1 - #)]}, With[{x = fT["twin", Numerator@t], y = fT["twin", Denominator@t]},
      x == 1 || y == 1 || With[{c = (y - 1)/(x - 1)}, Divisible[Numerator@c, Denominator@x] && Divisible[Denominator@c, Denominator@y]]]] &]];
lam2[s_, n_] := vp[fT[s, n] - 1, 2];
Do[pr["(f) ", s, ": odd 3 <= n <= 3000 with v_2(psi(n)) >= 0 (32.3 says none): ", With[{l = Select[Range[3, 3000, 2], lam2[s, #] >= 0 &]}, {Length@l, Take[l, UpTo[8]]}],
   "; primes p <= 3000 with numerator of psi(p) != 1: ", Count[Prime[Range[PrimePi[3000]]], p_ /; Numerator[fT[s, p] - 1] != 1]], {s, systems}];
(* (g) twin pencil lines are finite: all points (X, Y) of the line c with X <= 10^9, X composed of primes <= max(3, P(u)), B_X | u *)
smooth[P_, bound_] := Fold[Function[{l, p}, Flatten[Table[l p^j, {j, 0, Floor[Log[p, bound]]}]] /. x_ /; x > bound :> Nothing], {1}, Prime[Range[PrimePi[P]]]];
twinLine[c_] := Module[{u = Numerator@c, w = Denominator@c, xs, out = {}},
  xs = Select[smooth[Max[3, FactorInteger[u][[-1, 1]]], 10^9], # > 1 && Divisible[u, Denominator@fT["twin", #]] &];
  Do[With[{y = 1 + c (fT["twin", X] - 1)}, With[{Y = addr["twin", y]}, If[IntegerQ[Y] && CoprimeQ[X, Y], AppendTo[out, {X, Y}]]]], {X, xs}]; {Length@xs, out}];
Do[pr["(g) twin line c = ", c, ": {candidates X <= 10^9, points (X, Y)} = ", twinLine[c]], {c, {2, 3, 4, 5, 6, 3/2, 5/2, 5/3, 7/5, 35/6}}];
pr["(g) twin: prime pairs (p, q) on the line c: psi(q)/psi(p) = p/q; rand: psi(p) for p <= 23: ", fT["rand", #] - 1 & /@ Prime[Range[9]]];
(* (h) monotone generators *)
pr["(h) rand: first primes l < p with lambda_l < lambda_p: ", Take[Select[Subsets[Prime[Range[12]], {2}], sysReg["rand"]["lam"][#[[1]]] < sysReg["rand"]["lam"][#[[2]]] &], UpTo[5]],
  "; lambda_5, lambda_7 = ", sysReg["rand"]["lam"] /@ {5, 7}];
(* (ii) the 2-coordinate: proven bounds only (typical sizes are measured in D2) *)
Do[With[{F = Table[Lookup[coordsOf[s, n], 2, 0], {n, 2, 20000}]},
   pr["(ii) ", s, ": F = e_2 on 2..20000: min of F - log_3 n: ", N@Min[F - Log[3, Range[2, 20000]]], "; min of F - log_2 n: ", N@Min[F - Log[2, Range[2, 20000]]],
    "; n with F(n) = 1: ", Take[Flatten@Position[F, 1] + 1, UpTo[12]], "; F(p) for p <= 31: ", Lookup[coordsOf[s, #], 2, 0] & /@ Prime[Range[11]]]], {s, systems}];
With[{S = Table[fromCoords["twin", KeyTake[coordsOf["twin", n], {2, 3}]], {n, 2, 20000}]},
  pr["(ii) twin: S(n) = 3-smooth part: integer: ", AllTrue[S, IntegerQ], "; n <= S(n) <= n^(log 6/log 5): ", AllTrue[Transpose[{Range[2, 20000], S}], #[[1]] <= #[[2]] && N[Log[#[[2]]]/Log[#[[1]]]] <= N[Log[6]/Log[5]] + 10^-12 &],
   "; e_3 >= log_3 n: ", AllTrue[Range[2, 20000], coordsOf["twin", #][3] >= Log[3, #] &]]];
pr["(ii) meet >= 2^min(e_2) for integers 2 <= a < b <= 200: ", Table[s -> AllTrue[pairs, meet[s, ##] >= 2^Min[Lookup[coordsOf[s, #1], 2, 0], Lookup[coordsOf[s, #2], 2, 0]] & @@ # &], {s, systems}]];
(* tripod form of README 36: (k, b, q)/med = (alpha, beta, gamma), med(alpha, beta, gamma) = 1 *)
pr["tripod form on F_60: ", Table[s -> AllTrue[far, With[{k = Numerator@#, q = Denominator@#}, With[{mu = med[s, k, q - k, q]}, med[s, k/mu, (q - k)/mu, q/mu] == 1]] &], {s, systems}]];
