# Generalizations of Euler's Theorem

## Overview
- `wolfram/PartitionBijections.wl` implements the partition families $B_k(n)$, $E_k(n)$, $C_k(n)$, $B'_k(n)$ and the bijections $\psi$ and $\phi$ from the reference paper *Generalizations of Euler's Theorem to $k$-regular partitions*.
- Every public symbol follows Mathematica's package pattern so it can be loaded via `Get`/`Needs` inside `wolframscript` or Mathematica notebooks.
- Verification utilities exhaustively check the stated bijections for bounded values of $n$ and $k$ and are designed to be easily adjustable.

## Layout
- `wolfram/PartitionBijections.wl` – package with predicates (e.g. `EkPartitionQ`), enumerators (e.g. `CkPartitions`), and the bijections $\psi$ / $\phi$ and their inverses.
- `wolfram/RunVerification.wl` – calls `VerifyTheorem4` and `VerifyTheorem2` over configurable ranges; exits with status $0$ on success.
- `FORMULAS.md` – LaTeX-written definitions of the partition families and bijections implemented in the code.
- `TEST_SUMMARY.md` – record of the automated verification that was executed for this delivery.

## Running the Wolfram tests
1. Ensure `wolframscript.exe` is on your system. In this environment it lives at `"/mnt/d/Software/Wolfram Research/Mathematica/14.0/wolframscript.exe"`.
2. From the repository root execute:
   ```
   "/mnt/d/Software/Wolfram Research/Mathematica/14.0/wolframscript.exe" -file wolfram/RunVerification.wl
   ```
3. Successful runs print the summary association with `"Success" -> True` for both theorems and exit with code $0$. A non-zero exit highlights the failing $(n, k)$ pairs inside the printed association.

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
  ```

The verification helpers `VerifyTheorem4` and `VerifyTheorem2` return associations documenting whether the exhaustive checks succeeded plus any counterexamples if a failure occurs.
