PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
T = SuperparticularAddress; Ti = FromSuperparticularAddress; G = SuperparticularGCD;
(* a in (0,1)  ->  (X, Y) = (T(a/m), T((1-a)/m)), m = a ^ (1-a) *)
toXY[a_] := With[{m = G[a, 1 - a]}, {T[a/m], T[(1 - a)/m]}];
fromXY[{X_, Y_}] := With[{x = Ti[X], y = Ti[Y]}, x/(x + y)];
fs = Select[FareySequence[80], 0 < # < 1 &];
xy = toXY /@ fs;
Print["X, Y positive integers and coprime for all a in F_80: ", AllTrue[xy, VectorQ[#, IntegerQ] && Min[#] >= 1 && CoprimeQ @@ # &]];
Print["roundtrip a -> (X,Y) -> a: ", AllTrue[fs, fromXY[toXY[#]] == # &]];
cp = Select[Tuples[Range[60], 2], CoprimeQ @@ # &];
Print["roundtrip (X,Y) -> a -> (X,Y) for coprime X, Y <= 60: ", AllTrue[cp, toXY[fromXY[#]] == # &], ";  images distinct: ", DuplicateFreeQ[fromXY /@ cp]];
Print["m(a) = 1/(T^-1 X + T^-1 Y): ", AllTrue[fs, G[#, 1 - #] == 1/Total[Ti /@ toXY[#]] &]];
Print["example 3/7 -> ", toXY[3/7], "; (1,1) -> ", fromXY[{1, 1}], "; (2,1) -> ", fromXY[{2, 1}], "; (3,1) -> ", fromXY[{3, 1}], "; (3,2) -> ", fromXY[{3, 2}]];
(* Jan's g / m = med(x, y, x + y); claimed T-image: gcd(numerator of T(x + y), X Y) *)
Print["T(g/m) == GCD[Numerator[T(x+y)], X Y]: ", AllTrue[fs, With[{m = G[#, 1 - #], xyv = toXY[#]}, With[{x = Ti[xyv[[1]]], y = Ti[xyv[[2]]]},
    T[SuperparticularMedian[#, 1 - #, 1]/m] == GCD[Numerator[T[x + y]], xyv[[1]] xyv[[2]]]]] &]];
