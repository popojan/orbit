(* seeds 1/p (factors (p+1)/p, p prime) vs seeds 1/(p-1) (factors p/(p-1)) *)
ps = Prime@Range[60];
vec[r_] := IntegerExponent[Numerator[r], #] - IntegerExponent[Denominator[r], #] & /@ ps;
gP = vec[(# + 1)/#] & /@ Take[ps, 50];       (* (p+1)/p, p <= Prime[50]; primes of p+1 stay <= Prime[50] *)
gM = vec[#/(# - 1)] & /@ Take[ps, 50];
sub = Take[#, All, 50] &;
Print["det of exponent matrix, (p+1)/p: ", Det@sub@gP, "   p/(p-1): ", Det@sub@gM];
coordsIn[g_, r_] := LinearSolve[Transpose@sub@g, Take[vec[r], 50]];
Do[Print[r, ": coords in (p+1)/p basis ", DeleteCases[Transpose[{Take[ps, 50], coordsIn[gP, r]}], {_, 0}],
   " | in p/(p-1) basis ", DeleteCases[Transpose[{Take[ps, 50], coordsIn[gM, r]}], {_, 0}]], {r, {2, 3, 4, 5, 6, 5/4, 20/9, 4/3}}];
inMon[g_, r_] := AllTrue[coordsIn[g, r], # >= 0 &];
Print["integers 2..100 reachable with seeds 1/p (Jan's q = n-1): ", Select[Range[2, 100], inMon[gP, #] &]];
Print["integers 2..100 reachable with seeds 1/(p-1): ", Length@Select[Range[2, 100], inMon[gM, #] &], " of 99"];
(* brute force: products of <= 6 factors (p+1)/p, p prime <= 50, never equal 5 *)
fs = (# + 1)/# & /@ Prime@Range@PrimePi[50];
prods = Union@Flatten@Table[Times @@@ Subsets[Flatten@ConstantArray[fs, 2], {k}], {k, 1, 4}];
Print["5 among products of <= 4 factors (p+1)/p, p<=47 (each used at most twice): ", MemberQ[prods, 5], "; 3 is: ", MemberQ[prods, 3]];
