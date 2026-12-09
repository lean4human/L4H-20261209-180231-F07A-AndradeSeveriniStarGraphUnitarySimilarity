# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Andrade–Severini Claim 1 on unitary similarity of star-graph evolution maps

## Original statement

    Take a star with $n\ge 2$ vertices, center $1$, and leaves $2,\ldots,n$. For each leaf $i$, let $\ell_{1i}>0$ be the edge length and let $r_i\in\mathbb C$ be its reflection amplitude. Let $r_1,t_1\in\mathbb C$ be the common reflection and transmission amplitudes at the center, and fix a real wavenumber $k>0$.
    
    Put $z_{1i}=e^{\mathrm i k\ell_{1i}}$ and $D=\operatorname{diag}(z_{12},z_{12},\ldots,z_{1n},z_{1n})$. In the amplitude order $(a_{12},b_{12},\ldots,a_{1n},b_{1n})$, the scattering matrix $S$ is defined by the entries below. The indices $(i,0)$ and $(i,1)$ select the coordinates $a_{1i}$ and $b_{1i}$, respectively.
    
    $$
    S_{(i,a),(j,b)} =
    \begin{cases}
    r_i & a=0,\ b=1,\ j=i,\\
    r_1 & a=1,\ b=0,\ j=i,\\
    t_1 & a=1,\ b=0,\ j\ne i,\\
    0 & \text{otherwise}.
    \end{cases}
    $$
    
    Assume $S$ is unitary, as required by the paper’s scattering model. For every such choice, are the Schrödinger evolution matrix $U^S_{S_n}(k)=SD$ and the Green’s-function evolution matrix $U^G_{S_n}(k)=DS$ unitarily similar? Equivalently, does there exist a unitary matrix $W$ of size $2(n-1)$ such that
    
    $$
    W(SD)W^\ast=DS.
    $$

## Source or original work

    Fabiano M. Andrade and Simone Severini, “Unitary equivalence between the Green’s function and Schrödinger approaches for quantum graphs,” arXiv:1808.01154v2 (2018), DOI 10.1103/PhysRevA.98.062107. Claim 1 and the following paragraph, p. 4, left column. The evolution maps are defined by Eqs. (11), (12), and (18) on p. 3.

## Definitions and assumptions

    The paper uses positive metric edge lengths and positive wavenumber in the star-graph spectral setting. At the chosen $k$ the vertex amplitudes may depend on $k$. Equation (5) imposes unitarity on the vertex scattering matrices, which yields the global condition that $S$ is unitary stated on p. 3. The matrix $D$ uses the same phase on both coordinates of each edge, and $W^\ast$ denotes the conjugate transpose.
