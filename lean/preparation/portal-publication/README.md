# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    De Vos–De Baerdemacker conjecture on local minima in unitary matrix scaling

## Original statement

    For every positive integer $n$ and every complex $n\times n$ unitary matrix $A$, let $\lambda,\rho\in\mathbb{R}^n$ be the row and column phases and define
    
    $$
    B_{jk}(\lambda,\rho)=e^{\mathrm{i}(\lambda_j+\rho_k)}A_{jk},
    \qquad
    \Psi_A(\lambda,\rho)=n^2-\left|\sum_{j=1}^n\sum_{k=1}^n B_{jk}(\lambda,\rho)\right|^2.
    $$
    
    Is every local minimizer of $\Psi_A$ a global minimizer over $\mathbb{R}^n\times\mathbb{R}^n$?

## Source or original work

    Alexis De Vos and Stijn De Baerdemacker, Scaling a unitary matrix, arXiv:1401.7883v2 (6 February 2015). Open Systems & Information Dynamics 21 (2014), 1450013. DOI 10.1142/S1230161214500139. Appendix B, p. 16, the first two sentences of the final paragraph, beginning “We conjecture that all these stationary points are either maxima or saddle points or global minima.” The phase potential is defined on p. 15 after equation (8). See also §2, p. 4.

## Definitions and assumptions

    Fix $A$ when comparing phase pairs. A pair $x$ is a local minimizer if $\Psi_A(x)\le\Psi_A(y)$ for every $y$ in some neighborhood of $x$ in the usual product topology. Global minimality requires the same inequality for every phase pair $y$. The Lean target also includes $n=0$, for which the phase space is a singleton and the potential is identically zero.
