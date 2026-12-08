# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hooshmand’s Problem 3.24(i) on the infinite difference length of perfect powers

## Original statement

    Fix a positive integer $k$ and work in the additive group of integers. Define the set of perfect $k$th powers and its iterated differences by
    $$
    A(k)=\{m^k:m\in\mathbb Z_{\ge 0}\},\qquad
    D_0(k)=A(k),\qquad D_{j+1}(k)=\{a-b:a,b\in D_j(k)\}.
    $$
    The infinite difference length is the least nonnegative index $j$ with $D_j(k)=D_{j+1}(k)$. It is finite for these sets. Since $0,1\in A(k)$, the union of the positive iterates is $\mathbb Z$.
    
    Give a rule that computes the exact length $L(k)$ for every positive integer $k$. To verify its output, show that $L(k)\ge 1$, that every integer belongs to $D_{L(k)}(k)$, and that some integer lies outside $D_{L(k)-1}(k)$. For $j\ge 1$, membership in $D_j(k)$ means that there is a representation
    $$
    z=\sum_{i=1}^{2^{j-1}}a_i^k-\sum_{i=1}^{2^{j-1}}b_i^k,
    \qquad a_i,b_i\in\mathbb Z_{\ge 0}.
    $$
    Zero bases are allowed. The source gives $L(1)=1$ and $L(2)=2$.

## Source or original work

    Mohammad Hadi Hooshmand, Subindices and subfactors of infinite groups and numbers, arXiv:2604.08724v1 (9 April 2026), DOI 10.48550/arXiv.2604.08724. Section 3.1, p. 23, Problem 3.24(i), infinite difference length clause.

## Definitions and assumptions

    $k\in\mathbb Z_{>0}$. Differences are taken in $(\mathbb Z,+)$.
