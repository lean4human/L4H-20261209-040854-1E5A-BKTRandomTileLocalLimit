# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Benjamini–Kozma–Tzalik Conjecture 5 on the local limit of a uniform random tile

## Original statement

    Fix integers $d\ge 1$ and $r\ge 1$. For each $n\ge 1$, choose $X_n$ uniformly from $[n]^d$ and choose $S_n$ independently and uniformly from all tiles contained in $[n]^d$. Does the law of $(\mathbf 1_{\{X_n+u\in S_n\}})_{u\in B_r(0)}$ converge as $n\to\infty$ to the product law of independent Bernoulli$(1/3)$ variables?
    
    Equivalently, for every pattern $\eta:B_r(0)\to\{0,1\}$, the conjectured limit is
    $$
    \lim_{n\to\infty}\Pr\bigl(\mathbf 1_{\{X_n+u\in S_n\}}=\eta(u)\text{ for all }u\in B_r(0)\bigr)
    =\prod_{u\in B_r(0)}(1/3)^{\eta(u)}(2/3)^{1-\eta(u)}.
    $$

## Source or original work

    Itai Benjamini, Gady Kozma, and Elad Tzalik, The number of tiles of ℤᵈ, arXiv:2303.07956v2 (2026). §3, Conjecture 5, p. 5. The definition of tiling by translations is in §1, p. 1.

## Definitions and assumptions

    Write $[n]^d=\{1,\ldots,n\}^d\subseteq\mathbb Z^d$. A set $S$ is a tile if some set of translation vectors $T\subseteq\mathbb Z^d$ makes the translates $S+t$, $t\in T$, pairwise disjoint with union $\mathbb Z^d$. Each subset with this property is counted once. The center ranges over the whole box, and membership is zero at sites outside it.
    
    Take $B_r(0)=\{u\in\mathbb Z^d:\sum_{i=1}^d |u_i|\le r\}$, the closed ball for nearest-neighbor lattice distance. The statement for every fixed radius is equivalent to convergence on every fixed finite set of offsets, since each such set lies in some ball and its law is a marginal of a finite ball law.
