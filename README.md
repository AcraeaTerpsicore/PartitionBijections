# Generalizations of Euler's Theorem

## Overview
- `wolfram/PartitionBijections.wl` implements the partition families $A_k(n)$, $B_k(n)$, $E_k(n)$, $C_k(n)$, $B'_k(n)$, the stratified subsets $B'_{k,i}(n)$, $C_{k,i}(n)$, the Section 3 generating functions, the enumerative dashboards, and the $k=2$ Andrews–Kumar–Yee specializations along with the bijections $\psi$, $\phi$, and Glaisher’s map between $A_k$ and $B_k$ from the reference paper [*Generalizations of Euler's Theorem to $k$-regular partitions*](https://arxiv.org/abs/2511.14594).
- Every public symbol follows Mathematica's package pattern so it can be loaded via `Get`/`Needs` inside `wolframscript` or Mathematica notebooks.
- Verification utilities exhaustively check the stated bijections for bounded values of $n$ and $k$ and are designed to be easily adjustable.

## Layout
- `wolfram/PartitionBijections.wl` – package with predicates (e.g. `EkPartitionQ`, `AkPartitionQ`, `BPrimeKiPartitionQ`, `CkIPartitionQ`), enumerators (e.g. `CkPartitions`, `AkPartitions`, `BPrimeKiPartitions`, `CkIPartitions`), generating-function helpers (`BPrimeGeneratingSeries`, `CkGeneratingSeries`), Andrews–Kumar–Yee helpers (`AndrewsKumarYeeCPartitions`, `AndrewsKumarYeeDPartitions`), enumerative dashboards (`PartitionFamilyCounts`, `PartitionFamilyTable`, `PartitionFamilyDashboard`), tracing utilities (`TracePsiEkToBk`, `TracePsiBkToEk`, `TracePhiCkToBPrime`, `TracePhiBPrimeToCk`), and the bijections $\psi$, $\phi$, and `GlaisherAkToBk` plus their inverses.
- `wolfram/RunVerification.wl` – calls `VerifyTheorem4`, `VerifyTheorem2`, `VerifyGlaisher`, `VerifyStratification`, `VerifyGeneratingFunctions`, and `VerifyAndrewsKumarYee` over configurable ranges; exits with status $0$ on success.
- `FORMULAS.md` – LaTeX-written definitions of the partition families and bijections implemented in the code.
- `TEST_SUMMARY.md` – record of the automated verification that was executed for this delivery.

## Running the Wolfram tests
1. Ensure `wolframscript.exe` is on your system. In this environment it lives at `"/mnt/d/Software/Wolfram Research/Mathematica/14.0/wolframscript.exe"`.
2. From the repository root execute:
   ```
   "/mnt/d/Software/Wolfram Research/Mathematica/14.0/wolframscript.exe" -file wolfram/RunVerification.wl
   ```
3. Successful runs print the summary association with `"Success" -> True` for every verification and exit with code $0$. A non-zero exit highlights the failing $(n, k)$ pairs inside the printed association.

To change the verification depth, edit the arguments in `wolfram/RunVerification.wl` (the defaults are $1 \le n \le 10$ and $2 \le k \le 5$).

## Using the package
- Load the package inside Mathematica via:
  ```wolfram
  Get["/path/to/repo/wolfram/PartitionBijections.wl"];
  ```
- Enumerate sets, for example:
  ```wolfram
  PartitionBijections`EkPartitions[8, 3]
  PartitionBijections`BPrimePartitions[6, 4]
  ```
- Apply bijections:
  ```wolfram
  PartitionBijections`PsiEkToBk[{7, 6, 6, 3, 2, 2, 1, 1}, 3]
  PartitionBijections`PhiBPrimeToCk[{8, 2, 2, Sequence @@ Table[1, {14}]}, 3]
  PartitionBijections`GlaisherAkToBk[{6, 6, 3, 3, 1}, 2]
  PartitionBijections`BPrimeKiPartitions[26, 3, 3]
  PartitionBijections`CkIPartitions[27, 3, 3]
  SeriesCoefficient[PartitionBijections`BPrimeGeneratingSeries[3, 12], {q, 0, 9}]
  Normal[PartitionBijections`CkGeneratingSeries[3, 8]]
  AndrewsKumarYeeCPartitions[6]
  AndrewsKumarYeeDPartitions[7]
  Dataset[PartitionBijections`PartitionFamilyDashboard[3, 8]]
  PartitionBijections`PartitionFamilyTable[3, 6]
  PartitionBijections`TracePsiEkToBk[{7, 6, 6, 3, 2, 2, 1, 1}, 3]
  PartitionBijections`TracePhiBPrimeToCk[{8, 2, 2, Sequence @@ Table[1, {14}]}, 3]
  ```

The verification helpers `VerifyTheorem4`, `VerifyTheorem2`, `VerifyGlaisher`, `VerifyStratification`, `VerifyGeneratingFunctions`, and `VerifyAndrewsKumarYee` return associations documenting whether the exhaustive checks succeeded plus any counterexamples if a failure occurs.

## Future Extensions
- [ ] Weighted statistics (status: planned) – add functions to compute hook-length counts or other statistics mentioned in the references (e.g., Ballantine et al., Kim, Singh–Barman) restricted to $k$-regular/$k$-distinct partitions.
- [ ] Generating-function proofs for $C_k/B'_k$ (status: planned) – implement symbolic manipulations that automatically transform $\sum B'_k(n)q^{n+1}$ into $\sum C_k(n)q^n$ following Equation (2.5) to cross-check the analytic proof steps.
