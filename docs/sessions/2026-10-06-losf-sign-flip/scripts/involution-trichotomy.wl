(* conics as homogeneous parametrisations (s:w) -> P^2 *)
circ[{s_, w_}] := {w^2 - s^2, 2 s w, w^2 + s^2};
para[{s_, w_}] := {s w, 2 s^2 + 3 s w + 2 w^2, w^2};
(* involution with centre P: Mobius matrix on (s:w) *)
invol[pt_, P_] := Module[{s, w, s2, w2, d, cf, m},
   d = Det[{P, pt[{s, w}], pt[{s2, w2}]}];
   (* d vanishes on s2/w2 = s/w; divide it out *)
   cf = Factor[d];
   cf = Together[cf/(s w2 - s2 w)];
   (* remaining factor is bilinear: a s2 + b w2 = 0 with a,b linear in s,w *)
   m = CoefficientList[cf, {s2, w2}];
   (* solve a s2 + b w2 == 0 -> (s2:w2) = (-b : a) *)
   With[{a = Coefficient[cf, s2], b = Coefficient[cf, w2]},
    {{Coefficient[-b, s], Coefficient[-b, w]}, {Coefficient[a, s], Coefficient[a, w]}}]];
type[M_] := Sign[Tr[M]^2 - 4 Det[M]];
(* line through P1,P2 meets conic: discriminant of l.(pt(s,1)) as quadratic in s, homogeneous *)
lineType[pt_, P1_, P2_] := Module[{l = Cross[P1, P2], q, s, w},
   q = Expand[l . pt[{s, w}]];
   Sign[Coefficient[q, s w]^2 - 4 Coefficient[q, s^2] Coefficient[q, w^2]]];
check[pt_, P1_, P2_] := Module[{M = invol[pt, P2] . invol[pt, P1]},
   If[Det[M] == 0, Nothing, {type[M], lineType[pt, P1, P2]}]];
SeedRandom[1];
rnd := RandomInteger[{-6, 6}];
res = Table[
   With[{pt = RandomChoice[{circ, para}], P1 = {rnd, rnd, RandomChoice[{0, 1, 1}]}, P2 = {rnd, rnd, RandomChoice[{0, 1, 1}]}},
    If[P1 == {0, 0, 0} || P2 == {0, 0, 0} || MatrixRank[{P1, P2}] < 2, Nothing, check[pt, P1, P2]]], {4000}];
Print["random cases: ", Length[res], "   agreement: ", Count[res, {a_, a_}], "   mismatches: ", Count[res, {a_, b_} /; a != b]];
Print["type distribution {elliptic, parabolic, hyperbolic}: ", Count[res[[All, 1]], #] & /@ {-1, 0, 1}];
(* tangent-line cases, built deliberately: two centres on a tangent line *)
tan = Table[With[{pt = RandomChoice[{circ, para}], s0 = rnd, w0 = RandomChoice[{0, 1, 1}]},
    Module[{A = pt[{s0, w0}], T, P1, P2},
     If[A == {0, 0, 0}, Nothing,
      T = (D[pt[{s, w}], s] /. {s -> s0, w -> w0}) ; (* tangent direction point *)
      P1 = A + rnd T; P2 = A + rnd T + T;
      If[MatrixRank[{P1, P2}] < 2 || Det[{P1, P2, A}] =!= 0, Nothing, check[pt, P1, P2]]]]], {500}];
Print["tangent-line cases: ", Length[tan], "  all parabolic & tangent: ", Count[tan, {0, 0}]];
(* session cases *)
Print["Circ dual+conj (centres (1:0:0),(1:1:0)... reflections in two diameters 45deg apart): ", check[circ, {1, 0, 0}, {1, 1, 0}]];
Print["parabola flip+axis (centres (1:3:0),(1:0:0)): ", check[para, {1, 3, 0}, {1, 0, 0}]];
Print["flip involution on para fixes u=0: ", invol[para, {1, 3, 0}] . {0, 1}, "  axis involution: ", invol[para, {1, 0, 0}]];
Print["product (u:1): ", Simplify[(invol[para, {1, 0, 0}] . invol[para, {1, 3, 0}]) . {u, 1}]];
(* Euclidean limit: rotation about c = -i d/theta tends to translation by d *)
Print["limit of rotation: ", Limit[c + Exp[I th] (z - c) /. c -> I d/th, th -> 0]];
