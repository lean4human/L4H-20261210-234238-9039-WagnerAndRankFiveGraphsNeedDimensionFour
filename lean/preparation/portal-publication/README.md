# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum contextuality dimension of the Wagner and rank-five eight-vertex graphs

## Original statement

    Prove that, for each $G\in\{W,G_5\}$, the independence number is $\alpha(G)=3$ and every real realization in every dimension $d\le 3$ satisfies
    $$
    S_v(\psi)\le 3\|\psi\|^2\qquad\text{for every }\psi\in\mathbb R^d.
    $$
    Show that the score $3$ is attained by a realization and a unit state in dimension $3$, so $\eta_3(G)=3$. Show that some real realization and unit state in dimension $4$ give a score strictly greater than $3$, so $\eta_4(G)>3$ and $d^\ast(G)=4$.

## Source or original work

    Uğur Tamer, Berke Ünal, Alper Dizdar, Zafer Gedik and Özgür E. Müstecaplıoğlu. The Quad-C5 Graph: Maximum Contextuality Gap on Eight Vertices. arXiv:2605.12828v3 (2026). Section IV D, pages seven and eight, the Wagner graph upper bound question. Appendix B, subsections two and three, table V part a and table VI on page fifteen, dagger markers and edges for ranks three and five. Section II B, equations thirteen and twenty-five on pages three and four, definitions. Table I on page six, independence numbers.

## Definitions and assumptions

    Both graphs are simple and undirected on $\{0,1,\ldots,7\}$. Let $W$ be the Wagner graph of rank 3 and $G_5$ the graph of rank 5 in Table VI. Each pair below denotes an undirected edge.
    
    $$
    \begin{aligned}
    E(W)&=\{(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),\\
        &\qquad (6,7),(7,0),(0,4),(1,5),(2,6),(3,7)\},\\
    E(G_5)&=\{(0,3),(0,5),(1,4),(1,5),(1,6),(2,5),\\
          &\qquad (2,6),(2,7),(3,6),(3,7),(4,7),(5,7)\}.
    \end{aligned}
    $$
    
    For $d\in\mathbb N$, a realization is a family $(v_i)_{i=0}^{7}$ in $\mathbb R^d$ with $\|v_i\|=1$ for every vertex and $\langle v_i,v_j\rangle=0$ on every edge. Vectors at nonadjacent vertices may coincide and need not be orthogonal. For $\psi\in\mathbb R^d$, let $S_v(\psi)=\sum_{i=0}^{7}\langle\psi,v_i\rangle^2$. Write $\alpha(G)$ for the independence number. In a dimension admitting a realization, $\eta_d(G)$ is the supremum of $S_v(\psi)$ over realizations and unit $\psi$. By the Rayleigh quotient this is the dimension-restricted value in Eq. (13). Define $d^\ast(G)$ as the least dimension admitting a realization and a unit $\psi$ with $S_v(\psi)>\alpha(G)$.
