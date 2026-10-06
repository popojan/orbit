(* The pencil over F_p (README H10-H13). Step on the member eps: (p,q) -> (p - eps g q, q + g p), the class of (1+g i)^k, i^2 = -eps. *)
lucasU[P_, Q_, n_] := LinearRecurrence[{P, -Q}, {0, 1}, n + 1];
step[e_, g_][{p_, q_}] := {p - e g q, q + g p};

(* H10: projective period mod p divides p - chi(-eps), chi(0) = 0 *)
toFp[r_, p_] := Mod[Numerator[r] PowerMod[Denominator[r], -1, p], p];
chi[a_, p_] := If[a == 0, 0, JacobiSymbol[a, p]];
projPeriod[eP_, gP_, p_] := Module[{v = {1, 0}, k = 0, r},
  r = Do[v = Mod[{v[[1]] - eP gP v[[2]], v[[2]] + gP v[[1]]}, p]; k++;
    If[v[[2]] == 0 && v[[1]] != 0, Return[k]], {p + 2}]; If[r === Null, -1, r]];
SeedRandom[6];
res = Table[With[{e = RandomInteger[{-30, 30}]/RandomInteger[{1, 7}], g = RandomInteger[{1, 20}]/RandomInteger[{1, 7}], p = Prime[RandomInteger[{3, 60}]]},
    If[Mod[Denominator[e] Denominator[g], p] == 0, Nothing,
     With[{eP = toFp[e, p], gP = toFp[g, p]},
      If[gP == 0 || Mod[1 + eP gP^2, p] == 0, Nothing,
       With[{T = projPeriod[eP, gP, p], ch = chi[Mod[-eP, p], p]}, {e, g, p, ch, T, T > 0 && Divisible[p - ch, T]}]]]]], {600}];
Print["H10 cases: ", Length[res], "; all divide p - chi(-eps): ", AllTrue[res, Last], "; by chi: ", Counts[res[[All, 4]]]];
Print["H10 chi = 0 (p | eps): periods ", Union[Select[res, #[[4]] == 0 &] /. {e_, g_, p_, 0, T_, _} :> T - p], " relative to p (expect {0})"];
Print["H10 chi = -1 sample: ", Select[res, #[[4]] == -1 &][[;; 3]], "   chi = +1 sample: ", Select[res, #[[4]] == 1 &][[;; 3]]];

(* H11: tan^2(pi/p) generates the prime above p: Eisenstein minimal polynomial, constant term +-p *)
Print["H11 Eisenstein at p, constant term, degree (p-1)/2:"];
Do[With[{f = CoefficientList[MinimalPolynomial[Tan[Pi/p]^2, x], x]},
   Print["  p=", p, "  ", {Last[f] == 1 && AllTrue[Most[f], Mod[#, p] == 0 &] && Mod[First[f], p^2] != 0, First[f], Length[f] - 1 == (p - 1)/2}]],
  {p, Prime[Range[2, 11]]}];
Print["H11 U_k(2, 1+tau_7) - k in Q[tau]/(f), reduced mod (tau, 7), k=1..14: ",
  Table[With[{f = MinimalPolynomial[Tan[Pi/7]^2, t]}, PolynomialMod[PolynomialRemainder[lucasU[2, 1 + t, 14][[k + 1]] - k, f, t], 7] /. t -> 0], {k, 1, 14}]];
Print["H11 2cos(pi/p)+2 generates the same prime (so sec(pi/p) = -1 mod it): {p, Eisenstein, constant term} for p=3..31: ",
  Table[With[{f = CoefficientList[MinimalPolynomial[2 Cos[Pi/p] + 2, x], x]},
    {p, Last[f] == 1 && AllTrue[Most[f], Mod[#, p] == 0 &] && Mod[First[f], p^2] != 0, First[f]}], {p, Prime[Range[2, 11]]}]];

(* H12: Pell on the hyperbola eps = -D, step g = y1/x1 *)
fund[d_] := With[{c = Convergents[Sqrt[d], 80]}, First@Select[{Numerator[#], Denominator[#]} & /@ c, #[[1]]^2 - d #[[2]]^2 == 1 && #[[2]] > 0 &]];
Print["H12 {D, fundamental, m_k == y_k/x_k (k<=6), N == 1/x1^2}:"];
Do[With[{sol = fund[d]}, With[{g = sol[[2]]/sol[[1]], e = -d},
    Print["  ", {d, sol, (#[[2]]/#[[1]] & /@ NestList[step[e, g], {1, 0}, 6]) ===
        Table[With[{u = Expand[(sol[[1]] + sol[[2]] Sqrt[d])^k]}, Coefficient[u, Sqrt[d]]/(u /. Sqrt[d] -> 0)], {k, 0, 6}], 1 + e g^2 == 1/sol[[1]]^2}]]],
  {d, {2, 3, 5, 6, 7, 13, 61}}];
Print["H12 eps=-2, g=1 (norm -1 unit 1+sqrt2): (p_k,q_k) = ", NestList[step[-2, 1], {1, 0}, 7], " (A001333, A000129)"];

(* H14: the p-torsion of the period-p member reduces to the counting orbit: tan(k pi/p)/tan(pi/p) == k mod the prime above p *)
Nk[k_, x_] := Sum[Binomial[k, j] (-1)^((j - 1)/2) x^((j - 1)/2), {j, 1, k, 2}];
Dk[k_, x_] := Sum[Binomial[k, j] (-1)^(j/2) x^(j/2), {j, 0, k, 2}];
Print["H14 (a) N_k(x) - k D_k(x) divisible by x for all k < p, p <= 31: ",
  AllTrue[Prime[Range[2, 11]], With[{p = #}, AllTrue[Range[1, p - 1], PolynomialMod[Nk[#, x] - # Dk[#, x], x] === 0 &]] &],
  "; r_k = N_k(tau)/D_k(tau) check at p=7, k=1..6: ", Table[FullSimplify[Nk[k, Tan[Pi/7]^2]/Dk[k, Tan[Pi/7]^2] - Tan[k Pi/7]/Tan[Pi/7]], {k, 1, 6}]];
rk[k_, jp_, p_] := Tan[k jp Pi/p]/Tan[jp Pi/p];  (* conjugate under cos(pi/p) -> cos(jp pi/p), jp odd *)
normDiff[k_, p_] := Round[N[Product[rk[k, jp, p] - k, {jp, 1, p - 2, 2}], 60]];
Print["H14 (b) {p, all field norms of r_k - k divisible by p, norms for k=2,3}: ",
  Table[{p, AllTrue[Range[2, p - 1], Divisible[normDiff[#, p], p] &], normDiff[2, p], normDiff[3, p]}, {p, {5, 7, 11, 13, 17}}]];
Print["H14 (b) p=5 explicit r_2, r_3, r_4: ", RootReduce /@ {rk[2, 1, 5], rk[3, 1, 5], rk[4, 1, 5]}, " = 2, 3, 4 mod sqrt5"];
orbitAlg[e_, g_, n_] := NestList[RootReduce[(# + g)/(1 - e # g)] &, 0, n];
Print["H14 (c) p=7, g=1, eps=tan^2(pi/7): orbit m_k, and constant terms of MinimalPolynomial[m_k - k] (norms, all divisible by 7): ",
  With[{orb = orbitAlg[Tan[Pi/7]^2, 1, 6]}, {orb === (RootReduce[Tan[# Pi/7]/Tan[Pi/7]] & /@ Range[0, 6]),
    Table[With[{c = MinimalPolynomial[orb[[k + 1]] - k, x] /. x -> 0}, {c, Divisible[c, 7]}], {k, 1, 6}]}]];

(* H13: rational eps g^2 with a periodic projective orbit *)
Print["H13 rational eps g^2 = r/s, r,s<=12, with q_k = 0 for some 0<k<=60, and the first such k: ",
  Map[{#, First@FirstPosition[Rest@lucasU[2, 1 + #, 60], 0]} &,
   Select[DeleteDuplicates@Flatten@Table[r/s, {r, 1, 12}, {s, 1, 12}], AnyTrue[Rest@lucasU[2, 1 + #, 60], # == 0 &] &]]];
