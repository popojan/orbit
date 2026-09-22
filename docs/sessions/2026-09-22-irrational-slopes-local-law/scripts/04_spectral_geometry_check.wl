(* 04_spectral_geometry_check.wl -- facts behind open question 6 (spectral geometry), checked
   before rewriting it.  Master polynomial M(t) = (t^(p+q) - (2t-1)^q)/(t-1).
   F1  every root satisfies |2t-1| = |t|^(1+p/q) exactly (trivial from the equation) and every
       sub-unit root lies in the disk |t - 1/2| < 1/2.
   F2  the inner branch of the curve |2t-1| = |t|^(1+alpha) meets the real axis at exactly two
       points in (0,1): the smooth root rho0 and a point below 1/2; t = 1 is on the outer branch.
   F3  for q = 1 the master polynomial has complex roots (outside the unit disk) as soon as k >= 3,
       so "all roots are real" in the paper is false as written; only the interior root is real.
   F4  along convergents of phi the sub-unit roots fill the inner branch: the arguments
       arg(2 t_i - 1) spread over (-pi, pi) with discrepancy decreasing in q. *)
master[p_, q_] := Cancel[(t^(p + q) - (2 t - 1)^q)/(t - 1)];
Print["F3: q = 1, number of non-real roots of the master polynomial for k = 2..6: ",
  Table[Count[t /. NSolve[master[k, 1] == 0, t], _?(Abs[Im[#]] > 10^-9 &)], {k, 2, 6}]];
Print[""];
Do[Module[{p = Numerator[al], q = Denominator[al], roots, small, viol, disk, re},
   roots = t /. NSolve[master[p, q] == 0, t, WorkingPrecision -> 40];
   small = Select[roots, Abs[#] < 1 &];
   viol = Max[Abs[Abs[2 # - 1] - Abs[#]^(1 + p/q)] & /@ roots];
   disk = AllTrue[small, Abs[# - 1/2] < 1/2 &];
   re = Sort[Re /@ Select[small, Abs[Im[#]] < 10^-20 &]];
   Print[al, ": q = ", q, ", #small = ", Length[small], ", F1 max |curve violation| = ", ScientificForm[viol, 2],
    ", all small in |t-1/2|<1/2: ", disk, ", real small roots: ", N[re, 6],
    ", Re range of small roots: ", N[MinMax[Re /@ small], 4]]],
  {al, {3/2, 5/2, 7/3, 7/4, 8/5, 13/8, 21/13, 55/34}}];
Print[""];
Print["F4: discrepancy of {(arg(2t_i-1)+pi)/(2pi)} for the sub-unit roots along convergents of phi"];
Do[Module[{p = Numerator[al], q = Denominator[al], roots, small, u, disc},
   roots = t /. NSolve[master[p, q] == 0, t, WorkingPrecision -> 40];
   small = Select[roots, Abs[#] < 1 &];
   u = Sort[(Arg[2 # - 1] + Pi)/(2 Pi) & /@ small];
   disc = Max[Table[Max[Abs[i/Length[u] - u[[i]]], Abs[(i - 1)/Length[u] - u[[i]]]], {i, Length[u]}]];
   Print["  ", al, ": q = ", q, "  discrepancy = ", N[disc, 4], "  q*disc = ", N[q disc, 4]]],
  {al, {5/3, 8/5, 13/8, 21/13, 34/21, 55/34, 89/55}}];
