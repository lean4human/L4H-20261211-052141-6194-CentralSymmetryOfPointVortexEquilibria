# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Central symmetry of point vortex equilibria

## Original statement

    Determine whether every equilibrium described below is centrally symmetric about the origin, as conjectured by Barry and Kevrekidis. In other words, must every vortex index $j$ have an index $k$ satisfying $(x_k,y_k)=(-x_j,-y_j)$?

## Source or original work

    Anna M. Barry and P. G. Kevrekidis, Few-Particle Vortex Cluster Equilibria in Bose-Einstein Condensates: Existence and Stability, J. Phys. A: Math. Theor. 46, 445001 (2013). Conjecture Three dot Two in Section Three, subsection Two, page Five of the second arXiv version.

## Definitions and assumptions

    Let $N$ be any positive integer. Let $(x_j,y_j)\in\mathbb{R}^2$, for $j=1,\ldots,N$, be pairwise distinct point vortex positions with nonzero integer charges $S_j$. The paper includes vortices of higher charge magnitude. Let $\Omega>0$ be the constant precession frequency and take $b=2$ as in the paper. Write $d_{jk}=(x_j-x_k)^2+(y_j-y_k)^2$.
    
    An equilibrium means that for every $j=1,\ldots,N$ both right-hand sides of the equations of motion vanish:
    $$
    -S_j\Omega y_j-\sum_{\substack{1\le k\le N\\k\ne j}}\frac{S_k(y_j-y_k)}{d_{jk}}=0,
    \qquad
    S_j\Omega x_j+\sum_{\substack{1\le k\le N\\k\ne j}}\frac{S_k(x_j-x_k)}{d_{jk}}=0.
    $$
