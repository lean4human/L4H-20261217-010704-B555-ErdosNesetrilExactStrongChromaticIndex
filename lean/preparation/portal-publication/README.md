# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős–Nešetřil Conjecture on the Exact Strong Chromatic Index

## Original statement

    A strong edge coloring assigns colors to the edges of $G$ so that any two distinct edges of the same color have distance at least two. Equivalently, each color class is an induced matching, and such a coloring is a proper vertex coloring of the square $L(G)^2$ of the line graph. Let $\chi'_s(G)$ denote the least number of colors.
    
    Let $B(d)$ be given by
    $$
    B(d) =
    \begin{cases}
    \dfrac{5d^2}{4} & \text{if } d \text{ is even},\\[4pt]
    \dfrac{5d^2-2d+1}{4} & \text{if } d \text{ is odd}.
    \end{cases}
    $$
    
    The conjecture asserts that the largest value of $\chi'_s(G)$ among graphs of maximum degree at most $d$ is exactly $B(d)$ for every $d$. Thus every such graph should have a strong edge coloring with at most $B(d)$ colors, and for every $d$ some such graph requires $B(d)$ colors.
    
    The edge threshold $h_2(d)$ from Erdős Problems 934 is the least number of edges forcing a pair at distance at least two. Its known value is $B(d)+1$. The conjecture therefore says that every such graph admits a partition into at most $h_2(d)-1$ classes whose distinct edges are pairwise at distance at least two. If this holds, any graph with at least $h_2(d)$ edges has a pair at that distance by the pigeonhole principle. The threshold theorem by itself guarantees a single pair.

## Source or original work

    Erdős and Nešetřil’s strong edge-coloring problem, recorded by Erdős in 1988, page 81. The explicit parity form appears in Faudree, Schelp, Gyárfás and Tuza (1990), Conjecture 1, and in Cranston’s survey, Conjecture 28.

## Definitions and assumptions

    Let $d$ be a nonnegative integer, and let $G$ be a finite undirected simple graph of maximum degree at most $d$. The distance between edges is the minimum graph distance between their endpoints, with distance infinite across components.
