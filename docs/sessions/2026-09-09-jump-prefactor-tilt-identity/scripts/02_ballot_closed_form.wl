(* 02_ballot_closed_form.wl -- post-hoc identification (2026-09-09):
   F_q = P(first ruin in column q) equals the transposed Beatty ballot count
   B(q,p) 2^-(p+q) with B(q,p) = (p+q-1)!/(p! q!)  (paths (1,0)->(q,p) under
   floor(p x/q), times the flip probability 2^-(q-1)-(p+1)).
   Checks: (i) exact match with the DP values of script 01 for six slopes;
   (ii) Stirling constant: B(q,p) 2^-(p+q) q^(3/2) mu^-q -> 1/sqrt(2 pi a (1+a));
   (iii) tilt identity form: Q(tau=q) q^(3/2) -> sqrt(a/(2 pi (1+a))).
   Run: wolframscript -file 02_ballot_closed_form.wl *)

muF[a_] := (a + 1)^(a + 1)/(2^(a + 1) a^a);
ballotB[p_, q_] := (p + q - 1)!/(p! q!);
fq[p_, q_] := ballotB[p, q] 2^(-(p + q));

Print["=== (i) closed form vs DP values from script 01 ==="];
dpVals = {{3, 2, 1/16}, {5, 3, 7/256}, {8, 5, 99/8192},
  {13, 8, 9690/2^21}, {7, 4, 30/2048}, {17, 12, 1789515/2^29}};
Print[Table[{t[[1]]/t[[2]], fq[t[[1]], t[[2]]] == t[[3]], N[fq[t[[1]], t[[2]]], 12]}, {t, dpVals}]];

Print["=== (ii),(iii) Stirling constants along CF families ==="];
fams = Join[Table[{Fibonacci[k + 1], Fibonacci[k]}, {k, 5, 13}],
  Table[{Numerator[c], Denominator[c]}, {c, Select[Convergents[Sqrt[2], 10], Denominator[#] >= 12 &]}]];
Print["p/q | B 2^-(p+q) q^(3/2)/mu^q | 1/sqrt(2 pi a(1+a)) | alpha*(that) | sqrt(a/(2pi(1+a)))"];
Do[
  Module[{p = t[[1]], q = t[[2]], a},
    a = p/q;
    Print[p, "/", q, "  ", N[fq[p, q] q^(3/2)/muF[a]^q, 8], "  ",
      N[1/Sqrt[2 Pi a (1 + a)], 8], "  ",
      N[a fq[p, q] q^(3/2)/muF[a]^q, 8], "  ", N[Sqrt[a/(2 Pi (1 + a))], 8]]],
  {t, fams}];

Print["=== paths count sanity: direct enumeration for 3/2 and 5/3 ==="];
countPaths[p_, q_] := Module[{alpha = p/q, cnt},
  (* words with q-1 R and p U, prefix condition u <= floor(alpha m) at column m *)
  cnt[m_, u_] := cnt[m, u] = Which[u < 0 || u > Floor[alpha m], 0,
    m == q && u == p, 1, m > q, 0,
    True, cnt[m + 1, u] + cnt[m, u + 1]];
  cnt[1, 0]];
Print[{countPaths[3, 2], ballotB[3, 2]}, {countPaths[5, 3], ballotB[5, 3]}, {countPaths[8, 5], ballotB[8, 5]}];
