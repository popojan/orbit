Get[FileNameJoin[{DirectoryName[$InputFileName], "collinear.wl"}]];
fs = Select[FareySequence[120], 0 < # < 1 &];
Print["Jan's g(a) == SuperparticularMedian[a, 1 - a, 1] on F_120: ", AllTrue[fs, gC[#] == SuperparticularMedian[#, 1 - #, 1] &]];
Print["meet(a) == SuperparticularGCD[a, 1 - a] == sgcd(k, q - k)/q: ", AllTrue[fs, gMeet[#] == SuperparticularGCD[#, 1 - #] == SuperparticularGCD[Numerator@#, Denominator@# - Numerator@#]/Denominator@# &]];
Print["g >= meet on F_120: ", AllTrue[fs, gC[#] >= gMeet[#] &]];
Print["med(k, q-k, q) integer for coprime k < q <= 120: ", AllTrue[fs, IntegerQ[SuperparticularMedian[Numerator@#, Denominator@# - Numerator@#, Denominator@#]] &]];
