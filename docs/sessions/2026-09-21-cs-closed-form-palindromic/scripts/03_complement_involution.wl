(* HYPOTHESIS (pre-registered here before running):
   n := #master roots = p+q-1.  Subsets S of size q have complements of size n-q.
   p = q+1  <==>  n = 2q  <==>  complementation is an INVOLUTION on the conjugate index set.
   Since Prod_{all i}(1-t_i) = M(1) = p-q = 1 when p = q+1, we get
       Prod_{i in S}(1-t_i) * Prod_{i in S^c}(1-t_i) = 1,
   so if the unit factors satisfy u_S * u_{S^c} = 1 then  C_S * C_{S^c} = 1,
   i.e. the root multiset is closed under x -> 1/x, i.e. the minimal polynomial is PALINDROMIC.

   PREDICTION: C_S * C_{S^c} = 1 for every complementary pair at 3/2, 4/3, 5/4 (p = q+1),
   and complementation is NOT size-preserving at 5/2, 7/3 (p != q+1).
   WOULD FALSIFY: C_S * C_{S^c} != 1 at any p = q+1 slope. *)

masterPoly[p_, q_] := Cancel[(t^(p + q) - (2 t - 1)^q)/(t - 1)];
riseSeq[p_, q_] := Table[Floor[p (j + 1)/q] - Floor[p j/q], {j, 0, q - 1}];
ampl[ti_, rs_, j_] := Product[(2 ti - 1)/ti^(rs[[m + 1]] + 1), {m, 0, j - 1}];
cFromRoots[sub_, p_, q_] := Module[{rs = riseSeq[p, q], A, mat, c, s0, j0, rho},
  A = Table[ampl[ti, rs, j], {ti, sub}, {j, 0, q - 1}];
  mat = Table[A[[i, j + 1]]/sub[[i]], {j, 0, q - 1}, {i, 1, q}];
  c = LinearSolve[mat, ConstantArray[1, q]];
  s0 = Floor[p/q]; j0 = Mod[1, q];
  rho = Sum[c[[i]] A[[i, j0 + 1]] sub[[i]]^s0, {i, 1, q}];
  (1 - rho)/2];

prec = 300;
Do[
 Module[{p = Numerator[r], q = Denominator[r], roots, n, idx, subs, comp, cOf, prods, uprods},
  roots = t /. NSolve[masterPoly[p, q] == 0, t, WorkingPrecision -> prec];
  n = Length[roots]; idx = Range[n];
  Print["alpha = ", r, "   p-q = ", p - q, "   n = ", n, "   q = ", q,
    "   complement size = ", n - q, "   involution? ", n - q == q];
  If[n - q =!= q,
   Print["   (complementation changes subset size -- mechanism does not apply)\n"],
   subs = Subsets[idx, {q}];
   cOf[s_] := cFromRoots[roots[[s]], p, q];
   prods = Table[cOf[s] cOf[Complement[idx, s]], {s, subs}];
   uprods = Table[
     With[{sc = Complement[idx, s]},
      (cOf[s]/(Times @@ (1 - roots[[s]]))) (cOf[sc]/(Times @@ (1 - roots[[sc]])))],
     {s, subs}];
   Print["   #pairs checked = ", Length[prods]];
   Print["   max |C_S * C_S^c - 1| = ", N[Max[Abs[prods - 1]], 4]];
   Print["   max |u_S * u_S^c - 1| = ", N[Max[Abs[uprods - 1]], 4]];
   Print["   => root set closed under x -> 1/x : ", Max[Abs[prods - 1]] < 10^-50, "\n"]]],
 {r, {3/2, 4/3, 5/4, 5/2, 7/3}}];
