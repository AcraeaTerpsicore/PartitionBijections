# FORMULAS

- $\lambda = (\lambda_1, \dots, \lambda_\ell)$ denotes a partition with multiplicity function $f_\lambda(t)$ counting the occurrences of part $t$.
- $A_k(n) = \{\lambda \vdash n \mid \forall t,\ f_\lambda(t) \le k-1\}$ are the $k$-distinct partitions.
- $B_k(n) = \{\lambda \vdash n \mid \forall j,\ k\nmid \lambda_j\}$ are the $k$-regular partitions.
- $E_k(n) = \{\lambda \vdash n \mid k \nmid \lambda_1,\ \forall t \le \lceil \lambda_1/k \rceil - 1,\ f_\lambda(t) \le k-1\}$ are the partitions introduced in Theorem $4$.
- $C_k(n) = \{\lambda \vdash n \mid k \mid \lambda_1,\ \forall t \le \lambda_1/k,\ f_\lambda(t) \le k-1\}$ and $B'_k(n) = \{\lambda \vdash n \mid \forall j,\ k \nmid \lambda_j,\ \lambda_1 \equiv -1 \pmod{k}\}$.
- $B'_{k,i}(n) = \{\lambda \in B'_k(n) \mid \lambda_1 = ki - 1\}$ and $C_{k,i}(n) = \{\lambda \in C_k(n) \mid \lambda_1 = ki\}$ capture the stratification by largest part used in Section 3.
- $C(n)$ (the $k=2$ specialization) consists of partitions of $n$ whose largest part is even and all parts $\le \tfrac{1}{2}$ of that largest part occur at most once; $D(n)$ consists of partitions of $n$ where the smallest part $s$ (possibly $0$) appears exactly twice and every part $> s$ appears once.
- The generating functions $\sum_{n\ge 0} B'_k(n) q^n = \sum_{i\ge 1} \frac{(q^k;q^k)_{i-1} q^{ki-1}}{(q;q)_{ki-1}}$ and $\sum_{n\ge 0} C_k(n) q^n = \sum_{i\ge 0} \frac{(q^k;q^k)_i}{(q;q)_i} \frac{q^{ki}}{(q^{i+1};q)_{(k-1)i}}$ are exposed via `BPrimeGeneratingSeries` and `CkGeneratingSeries`.
- The map $\alpha: \mathbb{N} \to \text{Partitions}$ splits a part $t = k^a b$ with $k \nmid b$ into $\alpha(t) = \underbrace{(b, \ldots, b)}_{k^a\text{ copies}}$.
- Glaisher’s bijection between $A_k(n)$ and $B_k(n)$ is given by $\gamma(\lambda) = \bigcup_j \alpha(\lambda_j)$ and its inverse $s^{f_\mu(s)} \mapsto (s^{f_0}, (ks)^{f_1}, \ldots)$ with $f_\mu(s) = \sum_{j=0}^m f_j k^j$.
- The bijection $\psi: E_k(n) \to B_k(n)$ is $\psi(\lambda) = \bigcup_{j=1}^{\ell(\lambda)} \alpha(\lambda_j)$, and its inverse $\psi^{-1}$ rebuilds each block $s^{f_\mu(s)}$ by expressing $f_\mu(s) = \sum_{j=0}^m f_j k^j$ with $0 \le f_j \le k-1$ and setting
  \[
  \beta(s^{f_\mu(s)}) = \big(s^{f_0}, (ks)^{f_1}, \ldots, (k^{t-1}s)^{f_{t-1}}, (k^t s)^{\sum_{j=0}^{m-t} k^j f_{t+j}}\big),
  \]
  where $t = \min\{j \mid k^j s \ge i\}$ and $\lambda_1 = ki - r$, $1 \le r \le k-1$.
- The bijection $\phi: C_k(n+1) \to B'_k(n)$ is given by $\phi(\lambda) = \alpha(\lambda_1) \cup \bigcup_{j=2}^{\ell(\lambda)} \alpha(\lambda_j)$, with $\alpha(\lambda_1) = (ki-1)$ for $\lambda_1 = ki$. Its inverse uses the same $\beta$-construction with $t = \min\{j \mid k^j s > i\}$ and appends the part $ki$ recovered from the largest element of $B'_k(n)$.
- Theorem $4$: $\#B_k(n) = \#E_k(n)$ for $n \ge 1$.
- Stratifications: $B'_k(n) = \biguplus_{i \ge 1} B'_{k,i}(n)$ and $C_k(n) = \biguplus_{i \ge 1} C_{k,i}(n)$.
- Glaisher’s Theorem: $\#A_k(n) = \#B_k(n)$ for $n \ge 0$.
- Theorem $2$: $\#B'_k(n) = \#C_k(n+1)$ for $n \ge 0$.
- Andrews–Kumar–Yee ($k=2$): $\#B(n) = \#C(n+1)$ and $\#D(n+1) = 2\,\#C(n+1)$ (verified numerically for $n \ge 1$).
