# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Singular Orbit of Even-Period Antisymmetric Spectral Invariants

## Original statement

    For every even period $q=2m>6$, there exists $u\in V(I')\setminus\{0\}$ such that
    $$
    \{v\in V(I')\setminus\{0\}:\mu(v)>1\}
    =\{u,-u,\overline{u},-\overline{u}\},
    \qquad
    \mu(u)=2^{m-2}.
    $$
    Here $\mu(v)$ is the local multiplicity of the specialized scheme. Thus the claim requires a single orbit of nonzero singular points under negation and complex conjugation, with the stated multiplicity.

## Source or original work

    Matthew Faust, Leo Friedman, Gavin O’Malley, Rolando Ramos, and Aaryan Sharma. Algebraic Properties of the Ideal of Spectral Invariants for the Discrete Laplacian. First arXiv version, February 2026. Section Five, Conjecture Three, even-period clause after Table Two, page eleven.

## Definitions and assumptions

    Let $q=2m$ with $m\ge 4$. The value $q$ is a period of the potential and may be a multiple of its least period. Write $x=(x_1,\ldots,x_m)$ and set
    $$
    U(x)=(x_1,\ldots,x_m,-x_m,\ldots,-x_1).
    $$
    For a $q$-tuple $W$, let $L_W=L_W(1)$ be the Floquet matrix at parameter one. Its diagonal is $W$, its entries between cyclically adjacent sites are one, and all other entries are zero. Write $D_W(\lambda)=\det(L_W-\lambda I_q)$ and $\zeta_U(\lambda)=D_{U(x)}(\lambda)-D_0(\lambda)$. In $R=\mathbb C[x_1,\ldots,x_m]$ take
    $$
    p_k'=(-1)^{q+k}[\lambda^{q-2k}]\zeta_U(\lambda)
    \quad(1\le k\le m),
    \qquad
    I'=\langle p'_1,\ldots,p'_m\rangle.
    $$
    The coefficient operator $[\lambda^j]$ extracts the coefficient of $\lambda^j$. The set $V(I')\subseteq\mathbb C^m$ consists of the common zeros of these generators. For $v\in V(I')$, write $\mathfrak m_v$ for the maximal ideal of $R/I'$ at $v$. The scheme is zero-dimensional, so its multiplicity at $v$ is $\mu(v)=\dim_{\mathbb C}((R/I')_{\mathfrak m_v})$, using the defining ideal of the scheme. A point is singular exactly when $\mu(v)>1$. Complex conjugation acts coordinatewise.
