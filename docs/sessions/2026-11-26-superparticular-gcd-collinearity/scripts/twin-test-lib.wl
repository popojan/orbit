(* tests of twin-lib.wl: the generic coordinates fed with the Pratt basis against the paclet; round trips in all systems *)
Get[FileNameJoin[{DirectoryName[$InputFileName], "twin-lib.wl"}]];
PacletDirectoryLoad[DirectoryName[$InputFileName, 5]]; << Orbit`;
SeedRandom[7]; rs = Join[Range[1, 400], Table[RandomInteger[{1, 5000}]/RandomInteger[{1, 5000}], {600}]];
Print["pratt coordinates == paclet on ", Length@rs, " rationals: ", AllTrue[rs, KeySort[coordsOf["pratt", #]] === KeySort[SuperparticularCoordinates[#]] &]];
Print["pratt T, f, meet, join, med == paclet: ", {AllTrue[rs, addr["pratt", #] == SuperparticularAddress[#] &], AllTrue[Range[300], fT["pratt", #] == FromSuperparticularAddress[#] &],
   AllTrue[Partition[rs, 2], meet["pratt", ##] == SuperparticularGCD[##] & @@ # &], AllTrue[Partition[rs, 2], join["pratt", ##] == SuperparticularLCM[##] & @@ # &],
   AllTrue[Partition[rs, 3], med["pratt", ##] == SuperparticularMedian[##] & @@ # &]}];
Do[Print[s, ": fromCoords[coords r] == r: ", AllTrue[rs, fromCoords[s, coordsOf[s, #]] == # &], "; fT[T r] == r: ", AllTrue[rs, fT[s, addr[s, #]] == # &],
   "; T multiplicative: ", AllTrue[Partition[rs, 2], addr[s, #[[1]] #[[2]]] == addr[s, #[[1]]] addr[s, #[[2]]] &],
   "; meet*join == product: ", AllTrue[Partition[rs, 2], meet[s, ##] join[s, ##] == Times[##] & @@ # &]], {s, {"pratt", "twin", "rand"}}];
Print["twin coordinates of 2, 3, 5, 7: ", coordsOf["twin", #] & /@ {2, 3, 5, 7}];
Print["rand n_p, p <= 47: ", Normal@KeyTake[sysReg["rand"]["n"], Prime[Range[15]]]];
With[{d = dense["twin", 300]}, Print["dense twin 1..300: Exp[row.log] == n: ", Max[Abs[Exp[d[[2]] . d[[3]]] - Range[300]]] < 10^-9]];
