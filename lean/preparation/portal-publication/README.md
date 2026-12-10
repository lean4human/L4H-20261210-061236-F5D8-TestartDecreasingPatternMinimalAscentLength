# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Testart’s conjecture on the greatest length of minimal ascent sequences for a decreasing pattern

## Original statement

    For each integer $k\ge 3$, let $\rho_k=(k-1,k-2,\ldots,0)$. Prove that every $\rho_k$-minimal ascent sequence has length at most $k^2+2k-2$, and that this length is attained for every such $k$.

## Source or original work

    Benjamin Testart, On minimal pattern-containing inversion sequences, arXiv:2602.12130v2 (27 February 2026). §7, Ascent sequences, final bullet on printed p. 18, continued on p. 19.

## Definitions and assumptions

    An ascent is an adjacent pair whose values strictly increase. Write $\operatorname{asc}(u)$ for the number of ascents in a finite sequence $u$. An ascent sequence $\sigma=(\sigma_1,\ldots,\sigma_n)$ has nonnegative integer entries, starts at $\sigma_1=0$ when nonempty, and satisfies $\sigma_i\le 1+\operatorname{asc}(\sigma_1,\ldots,\sigma_{i-1})$ for $2\le i\le n$.
    
    Write $\tau\preceq\sigma$ when a subsequence at strictly increasing positions in $\sigma$ has the same relative order, including ties, as $\tau$. Thus $\rho_k\preceq\sigma$ means that $\sigma$ has a strictly decreasing subsequence of length $k$.
    
    A $\rho_k$-minimal ascent sequence is an ascent sequence $\sigma$ whose set of values is $\{0,\ldots,\max(\sigma)\}$ and for which $\rho_k\preceq\sigma$. In addition, every ascent sequence $\tau$ with $\rho_k\preceq\tau\preceq\sigma$ has length at least $n$.
