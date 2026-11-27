(* Control study (twin-control.md): coordinates of positive rationals in a basis {lambda_p} of the positive rationals.
   Systems: "pratt" p/(p-1); "twin" (p+1)/p (block {2,3}); "rand" p/n_p, n_p uniform in [Ceiling[p/2], p-1], n_2 = 1 *)
sysReg = <||>;
vp[r_, p_] := IntegerExponent[Numerator[r], p] - IntegerExponent[Denominator[r], p];
sysReg["pratt"] = <|"lam" -> (#/(# - 1) &), "block" -> {}|>;
sysReg["twin"] = <|"lam" -> ((# + 1)/# &), "block" -> {2, 3}|>;
randSeed = 20261127; randPmax = 20000;
sysReg["rand"] = Module[{ps = Prime[Range[2, PrimePi[randPmax]]], ns, tab},
   SeedRandom[randSeed]; ns = RandomInteger[{Ceiling[#/2], # - 1}] & /@ ps;
   tab = AssociationThread[Prepend[ps, 2], Prepend[ns, 1]]; <|"lam" -> (#/tab[#] &), "block" -> {}, "n" -> tab|>];

(* coordinates of a prime: block primes from the inverse of the exponent matrix of the block; otherwise the generator
   lambda_p has v_p = d = +-1 and no larger prime, so e(p) = d delta_p + e(p lambda_p^(-d)), a rational with smaller primes *)
blockCoords[s_] := blockCoords[s] = With[{B = sysReg[s]["block"], lam = sysReg[s]["lam"]},
   If[B === {}, <||>, With[{inv = Inverse[Table[vp[lam[p], l], {l, B}, {p, B}]]},
     Association[Table[B[[j]] -> DeleteCases[AssociationThread[B, inv[[All, j]]], 0], {j, Length@B}]]]]];
primeCoords[s_, p_] := primeCoords[s, p] = If[MemberQ[sysReg[s]["block"], p], blockCoords[s][p],
   Module[{lam = sysReg[s]["lam"][p], d, rest}, d = vp[lam, p];
    If[Abs[d] =!= 1, Print["not a unit diagonal at ", p]; Abort[]];
    rest = p lam^(-d);
    If[rest =!= 1 && Max[FactorInteger[rest][[All, 1]]] >= p, Print["not triangular at ", p]; Abort[]];
    DeleteCases[Merge[{<|p -> d|>, coordsOf[s, rest]}, Total], 0]]];
coordsOf[s_, 1] = <||>;
coordsOf[s_, r_Integer] := coordsOf[s, r] = coordsRaw[s, r];
coordsOf[s_, r_Rational] := coordsRaw[s, r];
coordsRaw[s_, r_] := DeleteCases[Merge[(#[[2]] primeCoords[s, #[[1]]]) & /@ FactorInteger[r], Total], 0];
fromCoords[s_, c_] := Times @@ KeyValueMap[sysReg[s]["lam"][#1]^#2 &, c];
(* T: read the coordinates in the prime basis; fT = T^-1, completely multiplicative with fT(p) = lambda_p *)
addr[s_, r_] := Times @@ KeyValueMap[#1^#2 &, coordsOf[s, r]];
fT[s_, 1] = 1; fT[s_, t_] := Times @@ (sysReg[s]["lam"][#1]^#2 & @@@ FactorInteger[t]);
latOp[op_][s_, rs__] := With[{cs = coordsOf[s, #] & /@ {rs}}, fromCoords[s, Association[(# -> op[Lookup[cs, #, 0]]) & /@ Union @@ (Keys /@ cs)]]];
meet = latOp[Min]; join = latOp[Max]; med = latOp[Median];
leq[s_, r_, t_] := AllTrue[Values[coordsOf[s, t/r]], # >= 0 &];
(* b between a and c: every coordinate of b between those of a and c *)
betweenQ[s_, a_, b_, c_] := med[s, a, b, c] == b;
(* dense coordinate matrix of 1..n over the primes <= n, and the logs of the generators *)
dense[s_, n_] := dense[s, n] = With[{ps = Prime[Range[PrimePi[n]]]},
   {ps, Developer`ToPackedArray[Table[Lookup[coordsOf[s, m], ps, 0], {m, n}]], N[Log[sysReg[s]["lam"] /@ ps], 20]}];
(* chart values q*value for a = k/q: "meet", "join", "med" of the triple (k, q - k, q) *)
chartValue[s_, "meet"][k_, q_] := meet[s, k, q - k];
chartValue[s_, "join"][k_, q_] := join[s, k, q - k];
chartValue[s_, "med"][k_, q_] := med[s, k, q - k, q];
