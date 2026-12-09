# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chruściński–Kimura–Ohno–Singal Conjecture 2 on the sharp Frobenius bound for q ≤ 0

## Original statement

    Is the following assertion of Conjecture 2 true? For every integer $n\ge 2$ and every real $q\le 0$, set
    
    $$
    \begin{aligned}
    g(n)&=\frac{n^2-3n+3}{n(n-1)},\\
    C(n,q)&=\max\{g(n)(1-q)^2,\ 1+q^2\}.
    \end{aligned}
    $$
    
    For all $A,B\in M_n(\mathbb C)$ with $\operatorname{tr} A=0$ or $\operatorname{tr} B=0$, one has
    
    $$
    \|[A,B]_q\|_F^2\le C(n,q)\|A\|_F^2\|B\|_F^2.
    $$
    
    The bound is sharp for every such $n,q$, meaning that its coefficient is the supremum of $\|[A,B]_q\|_F^2/(\|A\|_F^2\|B\|_F^2)$ over the admissible pairs with $A\ne 0$ and $B\ne 0$. Equivalently, there is such a pair attaining equality for each $n,q$, since the ratio is continuous on the compact domain of admissible unit-norm pairs.

## Source or original work

    Chruściński, Kimura, Ohno and Singal pose this as Conjecture 2 in §3 of arXiv:2202.11520v2 (18 March 2022), p. 13, equations (24) and (26).

## Definitions and assumptions

    The parameter $q$ is real and nonpositive. The matrices are complex $n\times n$ matrices of the same dimension $n\ge 2$. The trace condition is $\operatorname{tr} A=0$ or $\operatorname{tr} B=0$, including pairs for which both traces vanish. The deformed commutator is $[A,B]_q=AB-qBA$, and $\|A\|_F^2=\operatorname{tr}(AA^\dagger)=\sum_{i,j=1}^n|a_{ij}|^2$, with $A^\dagger$ the conjugate transpose. Zero matrices are allowed in the inequality. The ratio and the attainment clause use two nonzero matrices.
