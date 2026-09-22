(* 14_modular_structure.wl
   Tests PRE-REGISTERED hypotheses M1-M5 of README section 16 (Jan's modular question). *)

PacletDirectoryLoad[FileNameJoin[{DirectoryName[$InputFileName], "..", "..", "..", "..", "Orbit"}]];
Needs["Orbit`"];

(* robust replacement for First@BeattyBarrierConstant[...]@x : that idiom breaks at k = 2,
   where the exact value comes back as the radical (3 - Sqrt[5])/2 rather than a Root object *)
mp[alpha_] := MinimalPolynomial[
   BeattyBarrierConstant[alpha, Method -> "KernelRoots", WorkingPrecision -> Infinity], x];

Print["=== M1: closed form of the integer-slope minimal polynomial ==="];
Print["k\tmp_k(x)\t\t\t\t\tmatches (-1)^(k+1)((1-x)^(k+1)+2x-1)/x"];
Do[Module[{lhs = mp[k], rhs},
   rhs = Expand[(-1)^(k + 1) ((1 - x)^(k + 1) + 2 x - 1)/x];
   Print[k, "\t", lhs, "\t", Expand[lhs - rhs] === 0]],
 {k, 2, 10}];

Print[""];
Print["=== M2: reduction mod p, p = k an odd prime ==="];
Print["p\tmp_p mod p\t\tequals x^p-x^(p-1)+1\tequals x+(x-1)(x^(p-1)-1)"];
Do[Module[{poly = mp[p], red, f1, f2},
   red = PolynomialMod[poly, p];
   f1 = PolynomialMod[x^p - x^(p - 1) + 1, p];
   f2 = PolynomialMod[Expand[x + (x - 1) (x^(p - 1) - 1)], p];
   Print[p, "\t", red, "\t", PolynomialMod[red - f1, p] === 0, "\t\t",
     PolynomialMod[red - f2, p] === 0]],
 {p, {3, 5, 7, 11, 13}}];

Print[""];
Print["=== M2: the value table -- Jan's tab[p, {0, 2p}] ==="];
Do[Module[{poly = mp[p], vals, pred},
   vals = Table[Mod[poly, p], {x, 0, 2 p}];
   pred = Table[If[Mod[t, p] == 0, 1, Mod[t, p]], {t, 0, 2 p}];
   Print["p = ", p, "  values x=0..2p : ", vals];
   Print["          predicted      : ", pred, "   match: ", vals === pred]],
 {p, {3, 5, 7, 11}}];

Print[""];
Print["=== M3: factorisation of mp_p mod p ==="];
Do[Module[{poly = mp[p], facs},
   facs = FactorList[poly, Modulus -> p];
   Print["p = ", p, "\tfactor degrees ", Exponent[#[[1]], x] & /@ Select[facs, Exponent[#[[1]], x] > 0 &],
     "\tmultiplicities ", #[[2]] & /@ Select[facs, Exponent[#[[1]], x] > 0 &],
     "\troots in F_p: ", Count[Table[Mod[poly /. x -> t, p], {t, 0, p - 1}], 0]]],
 {p, {3, 5, 7, 11, 13, 17, 19, 23}}];

Print[""];
Print["=== M4: rational slopes, Frobenius mod a prime numerator a ==="];
Print["a/b\tkernel F(x) = (1-x)^(a+b)-2(1-x)^b+1 mod a  ==  1-(1-x)^b(1+x^a) mod a ?"];
Do[Module[{a = Numerator[r], b = Denominator[r], lhs, rhs},
   lhs = PolynomialMod[Expand[(1 - x)^(a + b) - 2 (1 - x)^b + 1], a];
   rhs = PolynomialMod[Expand[1 - (1 - x)^b (1 + x^a)], a];
   Print[r, "\t", PolynomialMod[lhs - rhs, a] === 0,
     "\t\tF(t) on F_a: ", Table[Mod[lhs /. x -> t, a], {t, 0, a - 1}],
     "\t1-(1-t)^b(1+t): ", Table[Mod[1 - (1 - t)^b (1 + t), a], {t, 0, a - 1}]]],
 {r, {3/2, 5/2, 5/3, 5/4, 7/2, 7/3, 7/4, 7/5, 7/6, 11/2, 11/3, 13/2}}];

Print[""];
(* M5: exploratory only, and SUPERSEDED by scripts 15/16, which explain the factorisation
   degrees via Frobenius orbits on q-subsets.  Kept here just to show that the VALUE table has
   no analogue of the integer-slope law.  Uses the compound-matrix P (exact, fast) rather than
   MinimalPolynomial of the exact constant: for degree >= 462 the latter returns an unreduced
   product of Root objects, and printing its reductions produced 600 KB lines -- the reason the
   first run of this script had to be stopped. *)
kerPoly[p_, q_] := Cancel[(y^(p + q) - 2 y^q + 1)/(y - 1)];
zetaPoly[p_, q_] := Expand[(-1)^(p + q - 1) (kerPoly[p, q] /. y -> 1 - z)];
companionMat[poly_, var_] := Module[{cl, dd},
  cl = CoefficientList[poly, var]; dd = Length[cl] - 1; cl = cl/Last[cl];
  Join[Table[If[jj == ii + 1, 1, 0], {ii, 1, dd - 1}, {jj, 1, dd}], {-Most[cl]}]];
compoundMat[mat_, q_] := Module[{subs = Subsets[Range[Length[mat]], {q}]},
  Table[Det[mat[[s, t]]], {s, subs}, {t, subs}]];
fullP[p_, q_] := Module[{pp},
  pp = CharacteristicPolynomial[compoundMat[companionMat[zetaPoly[p, q], z], q], x];
  Expand[pp/Coefficient[pp, x, Exponent[pp, x]]]];

Print["=== M5: values of the subset-product polynomial P mod a (a prime) ==="];
Print["a/b\tdeg P\tvalues P(t) mod a, t = 0..a-1\t\t(degrees: see scripts 15/16)"];
Do[Module[{a = Numerator[r], b = Denominator[r], pol, vals},
   pol = fullP[a, b];
   vals = Table[Mod[pol /. x -> t, a], {t, 0, a - 1}];
   Print[r, "\t", Exponent[pol, x], "\t", vals]],
 {r, {3/2, 5/2, 5/3, 5/4, 7/2, 7/3, 7/4, 7/5, 7/6, 11/2, 13/2}}];
