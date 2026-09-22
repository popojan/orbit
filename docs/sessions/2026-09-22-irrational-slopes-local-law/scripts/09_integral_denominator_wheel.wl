(* 09_integral_denominator_wheel.wl -- Jan's toy observation on the two cubics of the 5/2 slope:
   Denominator[Integrate[f, {x, 0, y}]] seems to be 420 exactly when y is prime.

   Claim to test (written before running):
     W1  f = (x^3-5x^2+4x-1)(x^3-4x^2+9x-9) = x^6 - 9x^5 + 33x^4 - 71x^3 + 85x^2 - 45x + 9.
     W2  With FF(y) = Integrate[f, {x,0,y}] and Nn(y) = 420 FF(y) in Z[y]:
         Denominator[FF(y)] = 420/GCD[420, Nn(y)], so the denominator is 420 iff GCD[Nn(y), 420] = 1.
     W3  Mod each prime r | 420 only the term with r | j+1 exactly survives, and Fermat collapses it:
           mod 7: Nn = 60 a6 y^7 = 4 y      (a6 = 1, monic)   -> 7 | Nn iff 7 | y
           mod 5: Nn = 84 a4 y^5 = 4 a4 y                     -> 5 | Nn iff 5 | y (since 5 does not divide a4 = 33)
           mod 3: Nn = 140 a2 y^3 + 70 a5 y^6 = 2 a2 y + a5 y^2 -> with a5 = -9 = 0, a2 = 85 = 1: = 2y
           mod 2: Nn = 105 a3 y^4 = a3 y                      -> odd iff y odd (a3 = -71 odd)
         Hence denominator = 420 iff GCD[y, 210] = 1 -- a wheel of 210, i.e. trial division by 2,3,5,7.
     W4  So "iff prime" fails at y = 3, 5, 7 (denominator < 420) and at every composite coprime to
         210: 121, 143, 169, 187, 209, 221, 247, ... The smallest is 11^2 = 121, just above Jan's
         plotting range 3..100 -- that is why the picture looked clean.
     W5  Nothing about the 5/2 cubics is needed: a random monic degree-6 integer polynomial shows
         the same wheel with probability (1/2)(4/5)(4/9) = 16/90 = 17.8% (odd a3; 5 not dividing a4;
         and the mod 3 pair (a2, a5) avoiding both nonzero classes). Control: 3000 random polynomials.
   Falsified by: any disagreement between the denominator-420 set and the coprime-to-210 set. *)

ff = Expand[(xx^3 - 5 xx^2 + 4 xx - 1) (xx^3 - 4 xx^2 + 9 xx - 9)];
Print["W1 f = ", ff, "   coefficients a0..a6 = ", CoefficientList[ff, xx]];
anti[poly_, y_] := Total[MapIndexed[#1 y^First[#2]/First[#2] &, CoefficientList[poly, xx]]];
ffint[y_] := anti[ff, y];
Print["    antiderivative = ", Together[ffint[yy]], ";  lcm(1..7) = ", LCM @@ Range[7]];
Print[""];

dens = Table[Denominator[ffint[y]], {y, 1, 250}];
set420 = Flatten[Position[dens, 420]];
coprime210 = Select[Range[250], GCD[#, 210] == 1 &];
Print["W2/W3 denominator-420 set == coprime-to-210 set on 1..250: ", set420 === coprime210];
Print["    denominators at y = 1..12: ", Take[dens, 12]];
Print["    y = 3, 5, 7 (prime, but dividing 210): denominators ", dens[[{3, 5, 7}]], "  -- NOT 420"];
comps = Select[coprime210, ! PrimeQ[#] && # > 1 &];
Print["W4 composite y coprime to 210 (denominator 420 although y is composite): ", comps];
Print["    the smallest is ", First[comps], " = ", FactorInteger[First[comps]],
  ", just above the plotted range 3..100 -- hence the clean picture"];
Print[""];

Print["    residues of Nn(y) = 420 FF(y) modulo each prime factor of 420, as polynomials in y:"];
nn[y_] := 420 ffint[y];
Do[Print["      mod ", r, ": ", PolynomialMod[Expand[nn[yy]], r],
   "   -> divisible iff ", r, " | y: ",
   AllTrue[Range[0, 4 r], Divisible[nn[#], r] == Divisible[#, r] &]], {r, {2, 3, 5, 7}}];
Print[""];

SeedRandom[20260922];
trial[] := Module[{a = Append[RandomInteger[{-100, 100}, 6], 1], g, s},
  g = Total[MapIndexed[#1 yy^First[#2]/First[#2] &, a]];
  s = Select[Range[210], Denominator[g /. yy -> #] == 420 &];
  s === Select[Range[210], GCD[#, 210] == 1 &]];
hits = Count[Table[trial[], {3000}], True];
Print["W5 control: ", hits, " of 3000 random monic degree-6 integer polynomials show the same wheel (",
  N[hits/3000, 3], " vs predicted 16/90 = ", N[16/90, 3], ")"];
Print["    -> the pattern is a property of the DEGREE and of three coefficient residues, not of the 5/2 cubics"];
Print[""];

(* the degree-9 factor Jan commented out *)
mp9 = xx^9 - 12 xx^8 + 69 xx^7 - 252 xx^6 + 650 xx^5 - 1158 xx^4 + 1288 xx^3 - 651 xx^2 + 180 xx - 27;
ffint9[y_] := anti[mp9, y];
Print["degree-9 factor (the minimal polynomial of C(5/2)): lcm(1..10) = ", LCM @@ Range[10],
  " = ", FactorInteger[LCM @@ Range[10]]];
dens9 = Table[Denominator[ffint9[y]], {y, 1, 210}];
full9 = Flatten[Position[dens9, LCM @@ Range[10]]];
Print["    y <= 210 with the full denominator 2520: ", Take[full9, UpTo[24]], If[Length[full9] > 24, " ...", ""]];
Print["    is that set the coprime-to-210 set? ", full9 === Select[Range[210], GCD[#, 210] == 1 &],
  ";  is it periodic mod 2520? ", Table[Denominator[ffint9[y]], {y, 1, 40}] === Table[Denominator[ffint9[y + 2520]], {y, 1, 40}]];
Print["    distinct denominators seen: ", Union[dens9]];
