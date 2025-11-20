(* ::Package:: *)

Module[{root, pkg, thm4, thm2, results, success},
  root = DirectoryName[$InputFileName];
  pkg = FileNameJoin[{root, "PartitionBijections.wl"}];
  Get[pkg];
  thm4 = PartitionBijections`VerifyTheorem4[10, 5];
  thm2 = PartitionBijections`VerifyTheorem2[10, 5];
  results = <|"Theorem4" -> thm4, "Theorem2" -> thm2|>;
  success = And @@ (Lookup[#, "Success"] & /@ Values[results]);
  Print["Verification summary: ", results];
  If[success, Exit[0], Exit[1]]
]
