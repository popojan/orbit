(* Words over the unit-remainder steps T (a = m^2), B (a = m), S (a = 1): remainder 1/m -> term m + a -> 1/m'. *)
step["T"][m_] := {m (m + 1), m + 1};
step["B"][m_] := {2 m, 2 m};
step["S"][m_] := {m + 1, m^2 + m};
expand[word_, m0_, periods_] := Module[{m = m0, terms = {}, ms = {m0}},
  Do[Do[With[{r = step[w][m]}, AppendTo[terms, r[[1]]]; m = r[[2]]], {w, word}]; AppendTo[ms, m], {periods}];
  {terms, ms}]

(* H9 *)
lucas[n_] := LucasL[n];
Do[Module[{w = First[c], cf = Last[c], terms, ms},
   {terms, ms} = expand[w, 1, 8];
   Print[StringJoin[Riffle[w, ","]], ": terms ", Take[terms, Min[9, Length[terms]]], " ...;  increasing distinct: ",
    OrderedQ[terms] && DuplicateFreeQ[terms], ";  1 - partial sum == 1/m_end: ", 1 - Total[1/terms] == 1/Last[ms],
    ";  closed form for k <= 8: ", ms == Table[cf[k], {k, 0, 8}]]],
  {c, {{{"B", "S"}, (5^(2^#) - 1)/4 &}, {{"S", "B"}, (3^(2^#) - 1)/2 &}, {{"B", "B", "S"}, (lucas[6 2^#] - 2)/16 &}}}];
(* B,S in closed form: 2/(y-1) + 2/(y+1) = 4/(y-1) - 4/(y^2-1) with y = 5^2^k telescopes to 4/(5-1) = 1 *)
Print["B,S: 1 - Sum[2/(5^2^k - 1) + 2/(5^2^k + 1), {k, 0, 6}] == 4/(5^2^7 - 1): ",
  1 - Sum[2/(5^2^k - 1) + 2/(5^2^k + 1), {k, 0, 6}] == 4/(5^2^7 - 1)];

(* H10: invariant c of the period map for words with exactly one S *)
cInv[word_] := Module[{m, P, A, B0, C0},
  P = m;
  Do[P = step[w][P][[2]], {w, word}];
  P = Expand[P]; {C0, B0, A} = CoefficientList[P, m];
  A C0 + B0/2 - B0^2/4];
words = Select[Flatten[Table[Tuples[{"T", "B", "S"}, n], {n, 1, 4}], 1], Count[#, "S"] == 1 &];
Print["words with one S, length <= 4: ", Length[words]];
Print["c = 0 or -2 for: ", Select[words, MemberQ[{0, -2}, cInv[#]] &]];
Print["c values: ", SortBy[Tally[cInv /@ words], First]];
Print["c for the table rows: ", {#, cInv[#]} & /@ {{"S"}, {"B", "S"}, {"S", "B"}, {"B", "B", "S"}, {"T", "S"}, {"B", "B", "B", "S"}}];

(* general steps a | m^2: X3 (a = m/2, m even) gives m' = 3m. Word B,X3,T,S has L(m) = 6m + 1, c = 0 *)
step["X3"][m_] := {3 m/2, 3 m};
Module[{terms, ms},
  {terms, ms} = expand[{"B", "X3", "T", "S"}, 1, 6];
  Print["B,X3,T,S: terms ", Take[terms, 8], "  distinct: ", DuplicateFreeQ[terms],
   ";  1 - partial sum == 1/m_end: ", 1 - Total[1/terms] == 1/Last[ms],
   ";  m_k == (45^2^k - 9)/36 for k <= 6: ", ms == Table[(45^2^k - 9)/36, {k, 0, 6}],
   ";  c = ", cInv[{"B", "X3", "T", "S"}]]];
(* c = 0 family p = 2(2j+1), q = j and the uniqueness of c = -2 among affine prefixes p m + q, p <= 64, 0 <= q < 4p *)
Print["affine prefixes pm+q (p <= 64, 0 <= q < 4p) with c = 0: ",
  Select[Flatten[Table[{p, q}, {p, 1, 64}, {q, 0, 4 p - 1}], 1], #[[1]] #[[2]] + #[[1]]/2 - #[[1]]^2/4 == 0 &]];
Print["... with c = -2: ", Select[Flatten[Table[{p, q}, {p, 1, 64}, {q, 0, 4 p - 1}], 1], #[[1]] #[[2]] + #[[1]]/2 - #[[1]]^2/4 == -2 &]];
