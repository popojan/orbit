(* Shared definitions, symmetric-step session of 2026-11-16, see ../README.md *)
(* step sets S+ : subsets of {1..c} containing c, gcd 1; the walk has steps +-s, s in S+, equal weights *)
stepSets[c_] := Select[Append[#, c] & /@ Subsets[Range[c - 1]], GCD @@ # == 1 &];
rep[s_, u_] := Sum[u^i, {i, 0, s - 1}];
(* reduced kernel: u^c (|S| - S(u)) = -(u-1)^2 Q(u) *)
qPoly[sp_, u_] := Expand[Sum[u^(Max[sp] - s) rep[s, u]^2, {s, sp}]];
kernelPoly[sp_, u_] := Expand[u^Max[sp] (2 Length[sp] - Sum[u^s + u^-s, {s, sp}])];
(* trace polynomial: Q(u) = u^m T(u + 1/u), m = c - 1; fej = s times the Fejer kernel in t = u + 1/u *)
fej[s_, t_] := s + Sum[2 (s - k) ChebyshevT[k, t/2], {k, 1, s - 1}];
tPoly[sp_, t_] := Expand[Sum[fej[s, t], {s, sp}]];
sumSq[sp_] := Total[sp^2];
nOdd[sp_] := Count[sp, _?OddQ];
squareQ[n_Integer] := n >= 0 && IntegerQ[Sqrt[n]];
