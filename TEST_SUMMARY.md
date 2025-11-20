# TEST SUMMARY

- Command: `"/mnt/d/Software/Wolfram Research/Mathematica/14.0/wolframscript.exe" -file wolfram/RunVerification.wl`
- Scope: Exhaustive enumeration for $1 \le n \le 10$ and $2 \le k \le 5$ covering $\#B_k(n) = \#E_k(n)$, $\#B'_k(n) = \#C_k(n+1)$, and $\#A_k(n) = \#B_k(n)$ (Glaisher).
- Result: `VerifyTheorem4`, `VerifyTheorem2`, and `VerifyGlaisher` all returned `<|"Success" -> True, "Failures" -> {}|>` with 40, 44, and 40 checked cases respectively; the wolframscript process exited with status $0$.
