# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Jana–Mahato–Sivasubramanian Conjecture 29 on the 2-Steiner coefficient peak of a path

## Original statement

    For an integer $n>5$, let $P_n$ be the path on vertices $1,\ldots,n$ with edges $e_i=\{i,i+1\}$ for $1\le i\le n-1$. Put $f_j=\{j,j+2\}$ for $1\le j\le n-2$ and use the ordered basis
    $$
    B=(e_1,f_1,e_2,f_2,\ldots,e_{n-2},f_{n-2},e_{n-1}).
    $$
    The 2-Steiner distance matrix $D_2(P_n)$ is indexed by two-element vertex subsets. For two such subsets $S,T$, its $(S,T)$ entry is the minimum number of edges in a connected subtree of $P_n$ containing $S\cup T$. Let $D_{P_n}=D_2(P_n)[B,B]$ be the principal submatrix with both rows and columns in the order given by $B$. Write
    $$
    \det(xI-D_{P_n})=\sum_{i=0}^{2n-3}a_i x^i.
    $$
    For every such $n$, does every index $\ell$ in $0,\ldots,2n-4$ satisfying
    $$
    |a_\ell|=\max_{0\le i\le 2n-4}|a_i|
    $$
    equal $n-1$?

## Source or original work

    Rakesh Jana, Iswar Mahato, and Sivaramakrishnan Sivasubramanian, Unimodality and peak location of the characteristic polynomials of two distance matrices of trees, arXiv:2407.03309v1 (3 July 2024). The journal version appears in Computational and Applied Mathematics 44, 223 (2025), DOI 10.1007/s40314-025-03163-5. §5.3, Conjecture 29, printed and PDF p. 18. The ordered basis and principal submatrix are given in Remark 23 and the following paragraph on p. 14.

## Definitions and assumptions

    The path order $n$ is an integer with $n>5$. The candidate index $\ell$ is an integer with $0\le\ell\le 2n-4$.
