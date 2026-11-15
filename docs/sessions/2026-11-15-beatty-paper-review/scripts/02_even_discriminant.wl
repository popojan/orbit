(* Run: wolframscript -file 02_even_discriminant.wl — part of the paper review of 2026-11-15, see ../README.md *)
nPoly[p_, q_] := PolynomialQuotient[y^(p + q) - 2 y^q + 1, y - 1, y];
swanT[p_, q_] := (-1)^((p + q) (p + q - 1)/2) ((p + q)^(p + q) - 2^(p + q) p^p q^q);
(* signed Swan formula, all parities, p+q <= 30 *)
all = Select[Flatten[Table[{p, q}, {p, 2, 29}, {q, 1, p - 1}], 1], CoprimeQ @@ # && Total[#] <= 30 && # != {5, 2} &];
Print["signed: disc N == Swan(T)/(p-q)^2 for ", Length[all], " slopes: ",
  AllTrue[all, Discriminant[nPoly @@ #, y] == swanT @@ #/(#[[1]] - #[[2]])^2 &]];
(* even p+q: p, q odd *)
ev = Select[Flatten[Table[{p, q}, {p, 3, 599, 2}, {q, 1, p - 2, 2}], 1], CoprimeQ @@ # && Total[#] <= 600 &];
Print["odd coprime pairs p>q, p+q <= 600: ", Length[ev]];
uOf[{p_, q_}] := With[{h = (p + q)/2, d = (p - q)/2}, (p^p q^q - h^(2 h))/d^2];
us = uOf /@ ev;
Print["u integer, odd, > 1 for all: ", AllTrue[us, IntegerQ[#] && OddQ[#] && # > 1 &]];
Print["|disc N| == 2^(p+q-2) u (p+q <= 40): ", AllTrue[Select[ev, Total[#] <= 40 &], Abs[Discriminant[nPoly @@ #, y]] == 2^(Total[#] - 2) uOf[#] &]];
Print["sign(disc N) == (-1)^(h-1) (p+q <= 40): ", AllTrue[Select[ev, Total[#] <= 40 &], Sign[Discriminant[nPoly @@ #, y]] == (-1)^(Total[#]/2 - 1) &]];
sq = Select[ev, IntegerQ[Sqrt[uOf[#]]] &];
Print["pairs with u a perfect square: ", sq];
has3mod4[m_] := AnyTrue[FactorInteger[m][[All, 1]], Mod[#, 4] == 3 &];
covered[{p_, q_}] := With[{h = (p + q)/2}, has3mod4[p q h] || (EvenQ[h] && Mod[p q, 8] != 1)];
cov = Select[ev, covered];
Print["covered by the two-squares lemma: ", Length[cov], " of ", Length[ev], "; uncovered: ", Length[ev] - Length[cov], ", first ", Take[Complement[ev, cov], UpTo[10]]];
(* which n = p+q-1 the new theorem reaches *)
okN[n_] := PrimeQ[n] || AllTrue[Most[Rest[Divisors[n]]], # <= 15 &];
Print["odd n <= 199 with n prime or all proper divisors <= 15: ", Count[Range[3, 199, 2], _?okN], " of ", Length[Range[3, 199, 2]]];
Print["composite such n: ", Select[Range[9, 400, 2], ! PrimeQ[#] && okN[#] &]];
Print["first n not reached: ", Take[Select[Range[3, 199, 2], ! okN[#] &], 12]];
Print["pairs p+q<=600 reached: ", Count[ev, pq_ /; okN[Total[pq] - 1]], " of ", Length[ev]];
