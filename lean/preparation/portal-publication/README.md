# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are largest nice families of mutually unbiased bases strongly unextendible?

## Original statement

    Let $d=\prod_{i=1}^{r}p_i^{n_i}$, where $r\ge 2$, the $p_i$ are distinct primes and the $n_i$ are positive integers. Put $m=\min_{1\le i\le r}(p_i^{n_i}+1)$. Consider any family of $m$ nice mutually unbiased orthonormal bases $\mathcal B_1,\ldots,\mathcal B_m$ of $\mathbb C^d$.
    
    Must every such family be strongly unextendible? Equivalently, is there never a unit vector $v\in\mathbb C^d$ satisfying $|\langle b,v\rangle|^2=1/d$ for every $j$ and every $b\in\mathcal B_j$?

## Source or original work

    Daniel McNulty and Stefan Weigert, Mutually Unbiased Bases in Composite Dimensions – A Review, arXiv version two, 2026. Problem Ten dot Ten on page seventy-nine.

## Definitions and assumptions

    Two orthonormal bases are mutually unbiased when $|\langle b,c\rangle|^2=1/d$ for all vectors $b,c$ from the two bases. The bases in the family must be pairwise mutually unbiased.
    
    For the family to be nice, there must be a single finite group $G$ of order $d^2$ and unitary matrices $U_g$ on $\mathbb C^d$ indexed by $G$. With $e$ the group identity, take $U_e=I$, require $\operatorname{Tr}(U_g)=0$ for $g\ne e$, and require $U_gU_h=\omega(g,h)U_{gh}$ for all $g,h\in G$, with $|\omega(g,h)|=1$. Each $\mathcal B_j$ must be a common orthonormal eigenbasis of a class of $d$ pairwise commuting matrices from this one error basis. Each class contains $I$ and distinct classes share only $I$.
