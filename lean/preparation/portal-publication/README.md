# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Optimal constant for spectral matching of normal matrices

## Original statement

    For $n\ge 1$ and $a,b\in\mathbb{C}^n$, let $G$ be the matrix with entries $G_{ij}=a_i-b_j$. Determine the exact smallest real constant $c_*$ such that, for every such $n,a,b$,
    $$
    \min_{\sigma\in S_n}\max_{1\le i\le n}|a_i-b_{\sigma(i)}|
    \;\le\;
    c_*\min_{W\in U(n)}\|W\circ G\|_2.
    $$
    Here $\circ$ is the Hadamard product and $\|\cdot\|_2$ is the operator norm induced by the Euclidean norm. The left side is the minimum of $\|P\circ G\|_2$ over permutation matrices $P$.
    
    Give the value of $c_*$ and prove the uniform bound and its sharpness. For each real $d<c_*$, sharpness requires some $n\ge 1$, some $a,b\in\mathbb{C}^n$, and some $W\in U(n)$ such that
    $$
    d\|W\circ G\|_2 < \max_{1\le i\le n}|a_i-b_{\sigma(i)}|
    \qquad\text{for every }\sigma\in S_n.
    $$

## Source or original work

    Lei-Hong Zhang and Ren-Cang Li, On a Conjecture Related to Eigenvalue Perturbations, September 2026 preprint. Section Five, printed page nine, the question on the smallest uniform constant.

## Definitions and assumptions

    The dimension $n$ ranges over all positive integers and the coordinates of $a$ and $b$ are arbitrary complex numbers. The set $S_n$ contains all permutations of $\{1,\ldots,n\}$, and $U(n)$ contains all complex $n$ by $n$ matrices with $W^*W=I_n$.
