(* 27: the doubling recurrence and the paclet's SuccessorOrbit: same group law on the conic, k -> 2k versus k -> k+1;
       exact (Cayley/Pythagorean) seed turns the doubling into an exact SuccessorOrbit subsequence with closed form. *)
<< Orbit`;
steps = <|"1-2s^2" -> ({2 #1 #2, 1 - 2 #1^2} &), "c^2-s^2" -> ({2 #1 #2, #2^2 - #1^2} &), "2c^2-1" -> ({2 #1 #2, 2 #2^2 - 1} &)|>;
run[seed_, step_, m_] := Module[{sc = seed}, Do[sc = step @@ sc, {m - 1}]; sc];
cayley[t_] := {t/(1 + t^2/4), (1 - t^2/4)/(1 + t^2/4)};     (* exact point at angle 2 arctan(t/2) *)
Print["=== (a) Cayley seed: exact SuccessorOrbit subsequence, closed form ==="];
Do[Module[{t = x/2^(m - 1), sc = Table[run[cayley[x/2^(m - 1)], steps[v], m], {v, Keys[steps]}]},
  Print["m=", m, "  three steps identical: ", AllTrue[Rest[sc], Together[# - sc[[1]]] === {0, 0} &], "  Delta = ", Simplify[sc[[1]] . sc[[1]] - 1],
    "  equals (sin,cos)(2^m arctan(x/2^m)): ", FullSimplify[sc[[1]] - {Sin[2^m ArcTan[x/2^m]], Cos[2^m ArcTan[x/2^m]]}] === {0, 0},
    "  c + i s == ((1+i x/2^m)/(1-i x/2^m))^(2^(m-1)): ", FullSimplify[sc[[1, 2]] + I sc[[1, 1]] - ((1 + I x/2^m)/(1 - I x/2^m))^(2^(m - 1))] === 0]], {m, 2, 5}];
Print["    phase series 2^m arctan(x/2^m) - x: ", Series[2^m ArcTan[x/2^m] - x, {x, 0, 7}] // Normal, "   (phi_Cayley(u) = arctan u - u, elementary)"];
Print["    error constants at x=1, m=10: polynomial seed / Cayley seed = ",
  N[(Total[run[{1/2^9, 1}, steps["1-2s^2"], 10]] - (Sin[1] + Cos[1]))/(Total[run[cayley[1/2^9], steps["1-2s^2"], 10]] - (Sin[1] + Cos[1])), 6], "   (predicted -8)"];
Print["=== (b) the two cosine steps differ by the Pell identity for Chebyshev polynomials ==="];
Print["    T_k^2 - (c^2-1) U_{k-1}^2 - 1 = 0 for k=1..8: ", Table[Simplify[ChebyshevT[k, c]^2 - (c^2 - 1) ChebyshevU[k - 1, c]^2 - 1], {k, 1, 8}]];
Print["    2 T_k^2 - 1 == T_{2k} == 1 - 2 (1 - c^2) U_{k-1}^2, k=1..6: ", Table[{Simplify[2 ChebyshevT[k, c]^2 - 1 - ChebyshevT[2 k, c]], Simplify[1 - 2 (1 - c^2) ChebyshevU[k - 1, c]^2 - ChebyshevT[2 k, c]]}, {k, 1, 6}]];
Print["=== (c) the doubled Cayley points are SuccessorOrbit values at k = 2^j (paclet call) ==="];
Module[{t = 1/8, c0, s0, o, par, th, A, ph, pts},
  {s0, c0} = cayley[t]; Print["    seed point (s0, c0) = ", {s0, c0}, "  Pythagorean triple ", {Numerator[s0], Numerator[c0], Denominator[s0]}];
  o = 1/(5 - 4 c0);   (* lambda = 2: c = (5 o - 1)/(4 o) = c0 *)
  Print["    SuccessorOrbit seed o = ", o, "  Chebyshev parameter c = ", SuccessorChebyshev[o][[1]], " == c0: ", SuccessorChebyshev[o][[1]] == c0];
  par = SuccessorSineParameters[o]; th = par["Frequency"]; A = par["Amplitude"]; ph = par["Phase"];
  Print["    cos(theta) from the paclet = ", N[Cos[th], 20], "  c0 = ", N[c0, 20], "  theta == 2 arctan(t/2): ", N[th - 2 ArcTan[t/2], 10]];
  pts = Table[run[{s0, c0}, steps["1-2s^2"], j + 1], {j, 0, 4}];   (* exact points at 2^j theta *)
  Print["    SuccessorOrbit[o, 2^j] for j=0..4: ", SuccessorOrbit[o, {1, 2, 4, 8, 16}]];
  Print["    A (sin(2^j th) cos ph + cos(2^j th) sin ph) from the doubled exact points: ", N[Table[A (pts[[j + 1, 1]] Cos[ph] + pts[[j + 1, 2]] Sin[ph]), {j, 0, 4}], 15]];
  Print["    exact orbit values numerically: ", N[SuccessorOrbit[o, {1, 2, 4, 8, 16}], 15]];
  Print["    Cassini invariant f[k]^2 - f[k-1] f[k+1] = o: ", Table[SuccessorOrbit[o, k]^2 - SuccessorOrbit[o, k - 1] SuccessorOrbit[o, k + 1], {k, 1, 4}] == ConstantArray[o, 4]];
  Print["    integer transfer matrix N and det = (lambda a)^2: ", SuccessorMatrix[o], "  det ", Det[SuccessorMatrix[o]], " = ", (2 Numerator[o])^2]];
Print["=== (d) the polynomial seed as the truncated Cayley point ==="];
Print["    cayley[t] series: ", Series[cayley[t], {t, 0, 4}] // Normal, "   polynomial seed (t, 1) = first order; Taylor cubic seed (t - t^3/6, 1 - t^2/2) differs at t^3"];
