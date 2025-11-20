# TEST SUMMARY

- Command: `"/mnt/d/Software/Wolfram Research/Mathematica/14.0/wolframscript.exe" -file wolfram/RunVerification.wl`
- Scope: Exhaustive enumeration for $1 \le n \le 10$ and $2 \le k \le 5$ covering $\#B_k(n) = \#E_k(n)$, $\#B'_k(n) = \#C_k(n+1)$, $\#A_k(n) = \#B_k(n)$ (Glaisher), the stratifications $B'_k(n)=\bigcup_i B'_{k,i}(n)$ plus $C_k(n)=\bigcup_i C_{k,i}(n)$, and the Section 3 generating functions.
- Result: `VerifyTheorem4`, `VerifyTheorem2`, `VerifyGlaisher`, `VerifyStratification`, and `VerifyGeneratingFunctions` all returned `<|"Success" -> True, "Failures" -> {}|>` with 40, 44, 40, 44, and 4 checked cases respectively; the wolframscript process exited with status $0$.
