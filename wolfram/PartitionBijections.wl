(* ::Package:: *)

BeginPackage["PartitionBijections`"];

KRegularPartitionQ::usage = "KRegularPartitionQ[partition, k] tests whether the partition is k-regular.";
KRegularPartitions::usage = "KRegularPartitions[n, k] lists all k-regular partitions of n.";

AkPartitionQ::usage = "AkPartitionQ[partition, k] tests whether the partition is k-distinct (A_k).";
AkPartitions::usage = "AkPartitions[n, k] lists all partitions in A_k(n).";

EkPartitionQ::usage = "EkPartitionQ[partition, k] tests the E_k(n) conditions.";
EkPartitions::usage = "EkPartitions[n, k] lists all partitions in E_k(n).";

CkPartitionQ::usage = "CkPartitionQ[partition, k] tests whether the partition lies in C_k(n).";
CkPartitions::usage = "CkPartitions[n, k] lists all partitions in C_k(n).";

BPrimePartitionQ::usage = "BPrimePartitionQ[partition, k] tests the B'_k(n) constraints.";
BPrimePartitions::usage = "BPrimePartitions[n, k] lists all partitions in B'_k(n).";
BPrimeKiPartitionQ::usage = "BPrimeKiPartitionQ[partition, k, i] tests whether the largest part equals ki-1.";
BPrimeKiPartitions::usage = "BPrimeKiPartitions[n, k, i] lists all partitions in B'_{k,i}(n).";
CkGeneratingSeries::usage = "CkGeneratingSeries[k, order] returns the truncated series for C_k(n)'s generating function up to q^order.";
BPrimeGeneratingSeries::usage = "BPrimeGeneratingSeries[k, order] returns the truncated series for B'_k(n)'s generating function up to q^order.";
PartitionFamilyCounts::usage = "PartitionFamilyCounts[k, n] summaries the cardinalities of the main families at (k,n).";
PartitionFamilyTable::usage = "PartitionFamilyTable[k, n] lists the partitions in each family at (k,n).";
PartitionFamilyDashboard::usage = "PartitionFamilyDashboard[k, maxN] aggregates PartitionFamilyCounts for 0<=n<=maxN.";

PsiEkToBk::usage = "PsiEkToBk[partition, k] applies the bijection ψ: E_k(n) -> B_k(n).";
PsiBkToEk::usage = "PsiBkToEk[partition, k] applies ψ^{-1}: B_k(n) -> E_k(n).";

GlaisherAkToBk::usage = "GlaisherAkToBk[partition, k] applies Glaisher's bijection from A_k(n) to B_k(n).";
GlaisherBkToAk::usage = "GlaisherBkToAk[partition, k] applies the inverse bijection from B_k(n) to A_k(n).";

PhiCkToBPrime::usage = "PhiCkToBPrime[partition, k] applies the bijection φ: C_k(n+1) -> B'_k(n).";
PhiBPrimeToCk::usage = "PhiBPrimeToCk[partition, k] applies φ^{-1}: B'_k(n) -> C_k(n+1).";
CkIPartitionQ::usage = "CkIPartitionQ[partition, k, i] tests whether the largest part equals ki.";
CkIPartitions::usage = "CkIPartitions[n, k, i] lists all partitions in C_{k,i}(n).";

VerifyTheorem4::usage = "VerifyTheorem4[maxN, maxK] exhaustively validates ψ for 1<=n<=maxN and 2<=k<=maxK.";
VerifyTheorem2::usage = "VerifyTheorem2[maxN, maxK] exhaustively validates φ for 1<=n<=maxN and 2<=k<=maxK.";
VerifyGlaisher::usage = "VerifyGlaisher[maxN, maxK] exhaustively validates the Glaisher bijection between A_k(n) and B_k(n).";
VerifyStratification::usage = "VerifyStratification[maxN, maxK] confirms the disjoint union decompositions B'_k(n)=\\cup_i B'_{k,i}(n) and C_k(n)=\\cup_i C_{k,i}(n).";
VerifyGeneratingFunctions::usage = "VerifyGeneratingFunctions[maxN, maxK] compares the symbolic generating series with enumerated counts for B'_k and C_k.";
AndrewsKumarYeeCPartitions::usage = "AndrewsKumarYeeCPartitions[n] lists C(n) from Theorem 0.1 (largest part even, parts <= half largest distinct).";
AndrewsKumarYeeDPartitions::usage = "AndrewsKumarYeeDPartitions[n] lists D(n) from Theorem 0.1 (smallest part repeated twice, others distinct).";
VerifyAndrewsKumarYee::usage = "VerifyAndrewsKumarYee[maxN] checks #C(n)=#B(n) and 2*C(n)=#D(n+1).";
TracePsiEkToBk::usage = "TracePsiEkToBk[partition, k] shows the α-decompositions applied when mapping E_k(n) to B_k(n).";
TracePsiBkToEk::usage = "TracePsiBkToEk[partition, k] shows the β-decompositions applied when mapping B_k(n) to E_k(n).";
TracePhiCkToBPrime::usage = "TracePhiCkToBPrime[partition, k] shows the α-decompositions for φ: C_k(n+1) -> B'_k(n).";
TracePhiBPrimeToCk::usage = "TracePhiBPrimeToCk[partition, k] shows the β-decompositions for φ^{-1}: B'_k(n) -> C_k(n+1).";

Begin["`Private`"];

ClearAll[canonicalPartition, requirePositiveK, splitOffKPower, alphaDecomposition, rebuildFromMultiplicity];

canonicalPartition[parts_List] := Sort[parts, Greater];

requirePositiveK[k_] /; k >= 2 := True;
requirePositiveK[k_] := (Message[PartitionBijections::kval, k]; False);

PartitionBijections::kval = "The parameter k must be an integer >= 2 (received `1`).";

splitOffKPower[t_Integer?Positive, k_Integer?Positive] := Module[
  {a = IntegerExponent[t, k]},
  <|"Power" -> a, "Base" -> Quotient[t, k^a]|>
];

alphaDecomposition[t_Integer?Positive, k_Integer?Positive] := Module[
  {data = splitOffKPower[t, k]},
  ConstantArray[data["Base"], k^data["Power"]]
];

alphaTrace[t_Integer?Positive, k_Integer?Positive] := Module[
  {data = splitOffKPower[t, k]},
  <|
    "Part" -> t,
    "kPower" -> data["Power"],
    "Base" -> data["Base"],
    "Output" -> alphaDecomposition[t, k]
  |>
];

rebuildFromMultiplicity[s_Integer?Positive, f_Integer?NonNegative, k_Integer?Positive, threshold_, comparator_] := Module[
  {parts = {}, remaining = f, t = 0, digit},
  While[comparator[k^t s, threshold],
    digit = Mod[remaining, k];
    remaining = Quotient[remaining, k];
    If[digit > 0, parts = Join[parts, ConstantArray[s k^t, digit]]];
    t++
  ];
  If[remaining > 0, parts = Join[parts, ConstantArray[s k^t, remaining]]];
  parts
];

expandMultiplicityToAk[s_Integer?Positive, f_Integer?NonNegative, k_Integer?Positive] := Module[
  {parts = {}, remaining = f, t = 0, digit},
  While[remaining > 0,
    digit = Mod[remaining, k];
    remaining = Quotient[remaining, k];
    If[digit > 0, parts = Join[parts, ConstantArray[s k^t, digit]]];
    t++
  ];
  parts
];

ClearAll[KRegularPartitionQ];
KRegularPartitionQ[partition_List, k_Integer?Positive] := And[
  partition =!= {},
  VectorQ[partition, IntegerQ[#] && # > 0 &],
  AllTrue[partition, Mod[#, k] =!= 0 &]
];

KRegularPartitions[n_Integer?NonNegative, k_Integer?Positive] := Select[
  IntegerPartitions[n],
  KRegularPartitionQ[#, k] &
];

ClearAll[AkPartitionQ];
AkPartitionQ[partition_List, k_Integer?Positive] := And[
  partition =!= {},
  VectorQ[partition, IntegerQ[#] && # > 0 &],
  AllTrue[Counts[partition], # <= k - 1 &]
];

AkPartitions[n_Integer?NonNegative, k_Integer?Positive] := Select[
  IntegerPartitions[n],
  AkPartitionQ[#, k] &
];

ClearAll[EkPartitionQ];
EkPartitionQ[partition_List, k_Integer?Positive] := Module[
  {m, i, counts},
  If[partition === {}, Return[False]];
  m = First[partition];
  If[Mod[m, k] == 0, Return[False]];
  i = Ceiling[m/k];
  counts = Counts[partition];
  And @@ (If[#1 <= i - 1, #2 <= k - 1, True] & @@@ Normal[counts])
];

EkPartitions[n_Integer?Positive, k_Integer?Positive] := Select[
  IntegerPartitions[n],
  EkPartitionQ[#, k] &
];

ClearAll[CkPartitionQ];
CkPartitionQ[partition_List, k_Integer?Positive] := Module[
  {m, i, counts},
  If[partition === {}, Return[False]];
  m = First[partition];
  If[Mod[m, k] =!= 0, Return[False]];
  i = Quotient[m, k];
  counts = Counts[partition];
  And @@ (If[#1 <= i, #2 <= k - 1, True] & @@@ Normal[counts])
];

CkPartitions[n_Integer?Positive, k_Integer?Positive] := Select[
  IntegerPartitions[n],
  CkPartitionQ[#, k] &
];

ClearAll[CkIPartitionQ];
CkIPartitionQ[partition_List, k_Integer?Positive, i_Integer?Positive] := Module[
  {sorted = Sort[partition, Greater]},
  CkPartitionQ[partition, k] && sorted =!= {} && First[sorted] == k i
];

CkIPartitions[n_Integer?Positive, k_Integer?Positive, i_Integer?Positive] := Select[
  CkPartitions[n, k],
  CkIPartitionQ[#, k, i] &
];

ClearAll[CkGeneratingSeries];
CkGeneratingSeries[k_Integer?Positive, order_Integer?NonNegative, var_: q] := Module[
  {maxI, expr},
  maxI = Ceiling[order/k] + 1;
  expr = Sum[
    QPochhammer[var^k, var^k, i] / QPochhammer[var, var, i] * var^(k i) / QPochhammer[var^(i + 1), var, (k - 1) i],
    {i, 0, maxI}
  ];
  Series[expr, {var, 0, order}]
];

ClearAll[BPrimePartitionQ];
BPrimePartitionQ[partition_List, k_Integer?Positive] := Module[
  {m},
  If[partition === {}, Return[False]];
  m = First[partition];
  And[
    Mod[m + 1, k] == 0,
    AllTrue[partition, Mod[#, k] =!= 0 &]
  ]
];

BPrimePartitions[n_Integer?NonNegative, k_Integer?Positive] := Select[
  IntegerPartitions[n],
  BPrimePartitionQ[#, k] &
];

ClearAll[BPrimeKiPartitionQ];
BPrimeKiPartitionQ[partition_List, k_Integer?Positive, i_Integer?Positive] := Module[
  {sorted = Sort[partition, Greater]},
  BPrimePartitionQ[partition, k] && sorted =!= {} && First[sorted] == k i - 1
];

BPrimeKiPartitions[n_Integer?NonNegative, k_Integer?Positive, i_Integer?Positive] := Select[
  BPrimePartitions[n, k],
  BPrimeKiPartitionQ[#, k, i] &
];

ClearAll[BPrimeGeneratingSeries];
BPrimeGeneratingSeries[k_Integer?Positive, order_Integer?NonNegative, var_: q] := Module[
  {maxI, expr},
  maxI = Ceiling[(order + 1)/k] + 1;
  expr = Sum[
    QPochhammer[var^k, var^k, i - 1] * var^(k i - 1) / QPochhammer[var, var, k i - 1],
    {i, 1, maxI}
  ];
  Series[expr, {var, 0, order}]
];

ClearAll[PsiEkToBk];
PsiEkToBk[partition_List, k_Integer?Positive] /; EkPartitionQ[partition, k] := canonicalPartition[
  Flatten[alphaDecomposition[#, k] & /@ partition]
];
PsiEkToBk[partition_List, k_Integer?Positive] := (Message[PsiEkToBk::domain, partition, k]; $Failed);
PsiEkToBk::domain = "The partition `1` is not in E_k(n) for k = `2`.";

ClearAll[TracePsiEkToBk];
TracePsiEkToBk[partition_List, k_Integer?Positive] /; EkPartitionQ[partition, k] := Module[
  {blocks = alphaTrace[#, k] & /@ partition},
  <|"Input" -> partition, "AlphaBlocks" -> blocks, "Output" -> PsiEkToBk[partition, k]|>
];
TracePsiEkToBk[partition_List, k_Integer?Positive] := (Message[PsiEkToBk::domain, partition, k]; $Failed);

ClearAll[PsiBkToEk];
PsiBkToEk[partition_List, k_Integer?Positive] /; KRegularPartitionQ[partition, k] := Module[
  {sorted = Sort[partition, Greater], mu1, i, counts, rebuilt},
  mu1 = First[sorted];
  i = Ceiling[mu1/k];
  counts = Tally[sorted];
  rebuilt = Flatten[rebuildFromMultiplicity[
      #[[1]], #[[2]], k, i, (#1 < #2) &
    ] & /@ counts];
  canonicalPartition[rebuilt]
];
PsiBkToEk[partition_List, k_Integer?Positive] := (Message[PsiBkToEk::domain, partition, k]; $Failed);
PsiBkToEk::domain = "The partition `1` is not in B_k(n) for k = `2`.";

ClearAll[TracePsiBkToEk];
TracePsiBkToEk[partition_List, k_Integer?Positive] /; KRegularPartitionQ[partition, k] := Module[
  {sorted = Sort[partition, Greater], mu1, i, counts, blockTraces},
  mu1 = First[sorted];
  i = Ceiling[mu1/k];
  counts = Tally[sorted];
  blockTraces = betaDecompositionTrace[#[[1]], #[[2]], k, i, (#1 < #2) &] & /@ counts;
  <|
    "Input" -> sorted,
    "LargestPart" -> mu1,
    "Threshold" -> i - 1,
    "Blocks" -> MapThread[
      <|"Part" -> #1[[1]], "Multiplicity" -> #1[[2]], "Digits" -> #2["Digits"], "Trace" -> #2["Trace"], "OutputParts" -> #2["Parts"]|> &,
      {counts, blockTraces}
    ],
    "Output" -> PsiBkToEk[partition, k]
  |>
];
TracePsiBkToEk[partition_List, k_Integer?Positive] := (Message[PsiBkToEk::domain, partition, k]; $Failed);

ClearAll[GlaisherAkToBk];
GlaisherAkToBk[partition_List, k_Integer?Positive] /; AkPartitionQ[partition, k] := canonicalPartition[
  Flatten[alphaDecomposition[#, k] & /@ partition]
];
GlaisherAkToBk[partition_List, k_Integer?Positive] := (Message[GlaisherAkToBk::domain, partition, k]; $Failed);
GlaisherAkToBk::domain = "The partition `1` is not in A_k(n) for k = `2`.";

ClearAll[GlaisherBkToAk];
GlaisherBkToAk[partition_List, k_Integer?Positive] /; KRegularPartitionQ[partition, k] := canonicalPartition[
  Flatten[expandMultiplicityToAk[#[[1]], #[[2]], k] & /@ Tally[partition]]
];
GlaisherBkToAk[partition_List, k_Integer?Positive] := (Message[GlaisherBkToAk::domain, partition, k]; $Failed);
GlaisherBkToAk::domain = "The partition `1` is not in B_k(n) for k = `2`.";

ClearAll[PhiCkToBPrime];
PhiCkToBPrime[partition_List, k_Integer?Positive] /; CkPartitionQ[partition, k] := Module[
  {sorted = Sort[partition, Greater], largest, tail},
  largest = First[sorted];
  tail = Rest[sorted];
  canonicalPartition[Join[{largest - 1}, Flatten[alphaDecomposition[#, k] & /@ tail]]]
];
PhiCkToBPrime[partition_List, k_Integer?Positive] := (Message[PhiCkToBPrime::domain, partition, k]; $Failed);
PhiCkToBPrime::domain = "The partition `1` is not in C_k(n) for k = `2`.";

ClearAll[TracePhiCkToBPrime];
TracePhiCkToBPrime[partition_List, k_Integer?Positive] /; CkPartitionQ[partition, k] := Module[
  {sorted = Sort[partition, Greater], largest, tail, blocks},
  sorted = Sort[partition, Greater];
  largest = First[sorted];
  tail = Rest[sorted];
  blocks = alphaTrace[#, k] & /@ tail;
  <|
    "Input" -> partition,
    "LargestPart" -> largest,
    "LargestPartImage" -> largest - 1,
    "TailAlphaBlocks" -> blocks,
    "Output" -> PhiCkToBPrime[partition, k]
  |>
];
TracePhiCkToBPrime[partition_List, k_Integer?Positive] := (Message[PhiCkToBPrime::domain, partition, k]; $Failed);

ClearAll[PhiBPrimeToCk];
PhiBPrimeToCk[partition_List, k_Integer?Positive] /; BPrimePartitionQ[partition, k] := Module[
  {sorted = Sort[partition, Greater], mu1, lambda1, i, counts, rebuilt},
  mu1 = First[sorted];
  lambda1 = mu1 + 1;
  i = Quotient[lambda1, k];
  counts = Tally[Rest[sorted]];
  rebuilt = Flatten[rebuildFromMultiplicity[
      #[[1]], #[[2]], k, i, (#1 <= #2) &
    ] & /@ counts];
  canonicalPartition[Join[{lambda1}, rebuilt]]
];
PhiBPrimeToCk[partition_List, k_Integer?Positive] := (Message[PhiBPrimeToCk::domain, partition, k]; $Failed);
PhiBPrimeToCk::domain = "The partition `1` is not in B'_k(n) for k = `2`.";

ClearAll[TracePhiBPrimeToCk];
TracePhiBPrimeToCk[partition_List, k_Integer?Positive] /; BPrimePartitionQ[partition, k] := Module[
  {sorted = Sort[partition, Greater], mu1, lambda1, i, counts, blockTraces},
  sorted = Sort[partition, Greater];
  mu1 = First[sorted];
  lambda1 = mu1 + 1;
  i = Quotient[lambda1, k];
  counts = Tally[Rest[sorted]];
  blockTraces = betaDecompositionTrace[#[[1]], #[[2]], k, i, (#1 <= #2) &] & /@ counts;
  <|
    "Input" -> partition,
    "LargestPart" -> mu1,
    "RecoveredLargestPart" -> lambda1,
    "Blocks" -> MapThread[
      <|"Part" -> #1[[1]], "Multiplicity" -> #1[[2]], "Digits" -> #2["Digits"], "Trace" -> #2["Trace"], "OutputParts" -> #2["Parts"]|> &,
      {counts, blockTraces}
    ],
    "Output" -> PhiBPrimeToCk[partition, k]
  |>
];
TracePhiBPrimeToCk[partition_List, k_Integer?Positive] := (Message[PhiBPrimeToCk::domain, partition, k]; $Failed);

ClearAll[partitionKey];
partitionKey[partition_List] := StringRiffle[partition, ","];

ClearAll[seriesCoefficientList];
seriesCoefficientList[series_SeriesData, var_, maxOrder_Integer?NonNegative] := Table[
  SeriesCoefficient[series, {var, 0, n}],
  {n, 0, maxOrder}
];
seriesCoefficientList[expr_, var_, maxOrder_Integer?NonNegative] := seriesCoefficientList[
  Series[expr, {var, 0, maxOrder}],
  var,
  maxOrder
];

ClearAll[betaDecompositionTrace];
betaDecompositionTrace[s_Integer?Positive, f_Integer?NonNegative, k_Integer?Positive, threshold_, comparator_] := Module[
  {parts = {}, remaining = f, t = 0, trace = {}, digit, within, digits = {}},
  While[comparator[k^t s, threshold],
    digit = Mod[remaining, k];
    remaining = Quotient[remaining, k];
    AppendTo[digits, digit];
    within = True;
    If[digit > 0, parts = Join[parts, ConstantArray[s k^t, digit]]];
    AppendTo[trace, <|"Power" -> t, "Digit" -> digit, "Part" -> s k^t, "WithinThreshold" -> within|>];
    t++
  ];
  AppendTo[digits, remaining];
  If[remaining > 0, parts = Join[parts, ConstantArray[s k^t, remaining]]];
  AppendTo[trace, <|"Power" -> t, "Digit" -> remaining, "Part" -> s k^t, "WithinThreshold" -> False|>];
  <|"Parts" -> parts, "Trace" -> trace, "Digits" -> digits|>
];

scanFailures[pairs_, forward_, backward_, k_] := Module[
  {forwardImages, backwardImages},
  forwardImages = forward /@ pairs["Domain"];
  backwardImages = backward /@ pairs["Codomain"];
  <|
    "ForwardSurjective" -> Sort[partitionKey /@ forwardImages] === Sort[partitionKey /@ pairs["Codomain"]],
    "BackwardSurjective" -> Sort[partitionKey /@ backwardImages] === Sort[partitionKey /@ pairs["Domain"]],
    "ForwardFixedPoints" -> TrueQ[partitionKey /@ (backward /@ forwardImages) == partitionKey /@ pairs["Domain"]],
    "BackwardFixedPoints" -> TrueQ[partitionKey /@ (forward /@ backwardImages) == partitionKey /@ pairs["Codomain"]]
  |>
];

ClearAll[VerifyTheorem4];
VerifyTheorem4[maxN_Integer?Positive, maxK_Integer?Positive] := Module[
  {failures = {}, checked = 0, details},
  Do[
    With[{b = KRegularPartitions[n, k], e = EkPartitions[n, k]},
      checked++;
      If[Length[b] =!= Length[e],
        AppendTo[failures, <|"n" -> n, "k" -> k, "Reason" -> "Cardinality mismatch"|>],
        details = scanFailures[
          <|"Domain" -> e, "Codomain" -> b|>,
          (PsiEkToBk[#, k] &),
          (PsiBkToEk[#, k] &),
          k
        ];
        If[!And @@ Values[details],
          AppendTo[failures, <|"n" -> n, "k" -> k, "Reason" -> "Bijection failure", "Details" -> details|>]
        ]
      ]
    ],
    {n, 1, maxN}, {k, 2, maxK}
  ];
  <|"Success" -> failures === {}, "CheckedCases" -> checked, "Failures" -> failures|>
];

ClearAll[VerifyTheorem2];
VerifyTheorem2[maxN_Integer?Positive, maxK_Integer?Positive] := Module[
  {failures = {}, checked = 0, details, c, bPrime},
  Do[
    c = CkPartitions[n + 1, k];
    bPrime = BPrimePartitions[n, k];
    checked++;
    If[Length[c] =!= Length[bPrime],
      AppendTo[failures, <|"n" -> n, "k" -> k, "Reason" -> "Cardinality mismatch"|>],
      details = scanFailures[
        <|"Domain" -> c, "Codomain" -> bPrime|>,
        (PhiCkToBPrime[#, k] &),
        (PhiBPrimeToCk[#, k] &),
        k
      ];
      If[!And @@ Values[details],
        AppendTo[failures, <|"n" -> n, "k" -> k, "Reason" -> "Bijection failure", "Details" -> details|>]
      ]
    ],
    {n, 0, maxN}, {k, 2, maxK}
  ];
  <|"Success" -> failures === {}, "CheckedCases" -> checked, "Failures" -> failures|>
];

ClearAll[VerifyGlaisher];
VerifyGlaisher[maxN_Integer?Positive, maxK_Integer?Positive] := Module[
  {failures = {}, checked = 0, details},
  Do[
    With[{a = AkPartitions[n, k], b = KRegularPartitions[n, k]},
      checked++;
      If[Length[a] =!= Length[b],
        AppendTo[failures, <|"n" -> n, "k" -> k, "Reason" -> "Cardinality mismatch"|>],
        details = scanFailures[
          <|"Domain" -> a, "Codomain" -> b|>,
          (GlaisherAkToBk[#, k] &),
          (GlaisherBkToAk[#, k] &),
          k
        ];
        If[!And @@ Values[details],
          AppendTo[failures, <|"n" -> n, "k" -> k, "Reason" -> "Bijection failure", "Details" -> details|>]
        ]
      ]
    ],
    {n, 1, maxN}, {k, 2, maxK}
  ];
  <|"Success" -> failures === {}, "CheckedCases" -> checked, "Failures" -> failures|>
];

ClearAll[VerifyStratification];
VerifyStratification[maxN_Integer?Positive, maxK_Integer?Positive] := Module[
  {failures = {}, checked = 0, bPrime, cSet, maxI, unionB, unionC, compare},
  compare[left_, right_, meta_] := If[
    Sort[partitionKey /@ left] =!= Sort[partitionKey /@ right],
    AppendTo[failures, Join[meta, <|"Reason" -> "Decomposition mismatch"|>]]
  ];
  Do[
    checked++;
    bPrime = BPrimePartitions[n, k];
    maxI = Floor[(n + 1)/k];
    unionB = Flatten[Table[BPrimeKiPartitions[n, k, i], {i, 1, maxI}], 1];
    compare[bPrime, unionB, <|"Family" -> "BPrime", "n" -> n, "k" -> k|>];
    If[n >= 1,
      cSet = CkPartitions[n, k];
      maxI = Floor[n/k];
      unionC = Flatten[Table[CkIPartitions[n, k, i], {i, 1, maxI}], 1];
      compare[cSet, unionC, <|"Family" -> "Ck", "n" -> n, "k" -> k|>];
    ],
    {n, 0, maxN}, {k, 2, maxK}
  ];
  <|"Success" -> failures === {}, "CheckedCases" -> checked, "Failures" -> failures|>
];

ClearAll[VerifyGeneratingFunctions];
VerifyGeneratingFunctions[maxN_Integer?Positive, maxK_Integer?Positive] := Module[
  {failures = {}, checked = 0, var = Unique["q"], seriesB, seriesC, coeffB, coeffC, countsB, countsC},
  Do[
    checked++;
    seriesB = BPrimeGeneratingSeries[k, maxN, var];
    coeffB = seriesCoefficientList[seriesB, var, maxN];
    countsB = Table[Length[BPrimePartitions[n, k]], {n, 0, maxN}];
    If[coeffB =!= countsB,
      AppendTo[failures, <|"Family" -> "BPrime", "k" -> k, "Mismatch" -> {coeffB, countsB}|>]
    ];
    seriesC = CkGeneratingSeries[k, maxN, var];
    coeffC = Table[SeriesCoefficient[seriesC, {var, 0, n}], {n, 1, maxN}];
    countsC = Table[Length[CkPartitions[n, k]], {n, 1, maxN}];
    If[coeffC =!= countsC,
      AppendTo[failures, <|"Family" -> "Ck", "k" -> k, "Mismatch" -> {coeffC, countsC}|>]
    ],
    {k, 2, maxK}
  ];
  <|"Success" -> failures === {}, "CheckedCases" -> checked, "Failures" -> failures|>
];

ClearAll[AndrewsKumarYeeCPartitions];
AndrewsKumarYeeCPartitions[n_Integer?NonNegative] := 
  If[n == 0, {{}}, CkPartitions[n, 2]];

ClearAll[AndrewsKumarYeeDPartitions];
AndrewsKumarYeeDPartitions[n_Integer?NonNegative] := Module[
  {res = {}, rem, partitions},
  Do[
    rem = n - 2 s;
    If[rem < 0, Break[]];
    partitions = Select[IntegerPartitions[rem], Function[μ,
      μ = Sort[μ, Greater];
      AllTrue[μ, # > s &] && Length[μ] == Length[DeleteDuplicates[μ]]
    ]];
    res = Join[res,
      Sort[Join[#, {s, s}], Greater] & /@ partitions
    ],
    {s, 0, Floor[n/2]}
  ];
  DeleteDuplicatesBy[res, partitionKey]
];

ClearAll[VerifyAndrewsKumarYee];
VerifyAndrewsKumarYee[maxN_Integer?NonNegative] := Module[
  {failures = {}, checked = 0, cCount, bCount, dCount},
  Do[
    checked++;
    cCount = Length[AndrewsKumarYeeCPartitions[n + 1]];
    bCount = Length[KRegularPartitions[n, 2]];
    dCount = Length[AndrewsKumarYeeDPartitions[n + 1]];
    If[cCount =!= bCount,
      AppendTo[failures, <|"n" -> n, "Reason" -> "C vs B mismatch", "Values" -> {cCount, bCount}|>]
    ];
    If[2 cCount =!= dCount,
      AppendTo[failures, <|"n" -> n, "Reason" -> "2C vs D mismatch", "Values" -> {2 cCount, dCount}|>]
    ],
    {n, 1, maxN}
  ];
  <|"Success" -> failures === {}, "CheckedCases" -> checked, "Failures" -> failures|>
];

ClearAll[partitionFamilyData];
partitionFamilyData[k_Integer?Positive, n_Integer?NonNegative] := Module[
  {ak, bk, ek, ck, bprime},
  ak = AkPartitions[n, k];
  bk = KRegularPartitions[n, k];
  ek = If[n >= 1, EkPartitions[n, k], {}];
  ck = If[n >= 1, CkPartitions[n, k], {}];
  bprime = BPrimePartitions[n, k];
  <|
    "n" -> n,
    "A_k" -> ak,
    "B_k" -> bk,
    "E_k" -> ek,
    "C_k" -> ck,
    "B'_k" -> bprime
  |>
];

ClearAll[PartitionFamilyTable];
PartitionFamilyTable[k_Integer?Positive, n_Integer?NonNegative] := partitionFamilyData[k, n];

ClearAll[PartitionFamilyCounts];
PartitionFamilyCounts[k_Integer?Positive, n_Integer?NonNegative] := Module[
  {data = partitionFamilyData[k, n]},
  Join[<|"n" -> data["n"]|>, Map[Length, KeyDrop[data, {"n"}]]]
];

ClearAll[PartitionFamilyDashboard];
PartitionFamilyDashboard[k_Integer?Positive, maxN_Integer?NonNegative] := PartitionFamilyCounts[k, #] & /@ Range[0, maxN];

End[];

EndPackage[];
