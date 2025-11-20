# TEST SUMMARY

- Command: `"/mnt/d/Software/Wolfram Research/Mathematica/14.0/wolframscript.exe" -file wolfram/RunVerification.wl`
- Scope: Exhaustive enumeration for $1 \le n \le 10$ and $2 \le k \le 5$ covering both $\#B_k(n) = \#E_k(n)$ and $\#B'_k(n) = \#C_k(n+1)$.
- Result: Both `VerifyTheorem4` and `VerifyTheorem2` returned `<|"Success" -> True, "Failures" -> {}|>` (40 and 44 checked cases respectively); the wolframscript process exited with status $0$.
