(* ::Package:: *)

Module[{root, pkg, thm4, thm2, glaisher, strat, gfs, aky, results, success},
  root = DirectoryName[$InputFileName];
  pkg = FileNameJoin[{root, "PartitionBijections.wl"}];
  Get[pkg];
  thm4 = PartitionBijections`VerifyTheorem4[10, 5];
  thm2 = PartitionBijections`VerifyTheorem2[10, 5];
  glaisher = PartitionBijections`VerifyGlaisher[10, 5];
  strat = PartitionBijections`VerifyStratification[10, 5];
  gfs = PartitionBijections`VerifyGeneratingFunctions[10, 5];
  aky = PartitionBijections`VerifyAndrewsKumarYee[10];
  results = <|"Theorem4" -> thm4, "Theorem2" -> thm2, "Glaisher" -> glaisher, "Stratification" -> strat, "Generating" -> gfs, "AKY" -> aky|>;
  success = And @@ (Lookup[#, "Success"] & /@ Values[results]);
  Print["Verification summary: ", results];
  If[success, Exit[0], Exit[1]]
]
