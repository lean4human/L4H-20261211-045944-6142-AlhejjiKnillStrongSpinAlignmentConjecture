# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Strong spin alignment conjecture

## Original statement

    Form the two alignment operators on the full tensor product.
    
    $$
    A=\sum_{I\subseteq[n]}\mu_I P^{\otimes I}\otimes Q^{\otimes I^c},
    \qquad
    B=\sum_{I\subseteq[n]}\mu_I |\psi_I\rangle\langle\psi_I|\otimes Q^{\otimes I^c}.
    $$
    
    For a self-adjoint operator $X$, write $\lambda_j(X)$ for its eigenvalues in nonincreasing order, counted with multiplicity. Does $A$ majorize $B$ spectrally for every choice above, so that the following relations always hold?
    
    $$
    \sum_{j=1}^k\lambda_j(A)\ge\sum_{j=1}^k\lambda_j(B)
    \quad\text{for every }1\le k<d^n,
    \qquad
    \sum_{j=1}^{d^n}\lambda_j(A)=\sum_{j=1}^{d^n}\lambda_j(B)
    $$

## Source or original work

    Mohammad A. Alhejji and Emanuel Knill, Towards a resolution of the spin alignment problem, Conjecture Three dot Five on page 15 of the March 2024 arXiv version.

## Definitions and assumptions

    Let $d\ge 1$ be an arbitrary local dimension and $n$ an arbitrary nonnegative integer counting the sites. Write $[n]=\{1,\ldots,n\}$, $I^c=[n]\setminus I$, and $H_I=\bigotimes_{i\in I}\mathbb C^d$. Let $Q$ be any positive semidefinite operator of trace one on $\mathbb C^d$ and let $q_1$ be any unit eigenvector for its largest eigenvalue. Write $P=|q_1\rangle\langle q_1|$.
    
    Let $(\mu_I)_{I\subseteq[n]}$ be any probability distribution on the subsets of $[n]$, so $\mu_I\ge 0$ and $\sum_{I\subseteq[n]}\mu_I=1$. Independently for each $I\subseteq[n]$, let $\psi_I$ be any unit vector in $H_I$. In each tensor product below, the operators on $I$ and $I^c$ act on their indicated sites. The empty tensor product is the scalar identity.
