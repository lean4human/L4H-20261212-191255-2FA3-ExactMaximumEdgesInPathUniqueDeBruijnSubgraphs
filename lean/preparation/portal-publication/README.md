# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact Maximum Edge Count of Path-Unique de Bruijn Subgraphs

## Original statement

    Let $q$ and $d$ be positive integers and set $[q]=\{1,\ldots,q\}$. The directed de Bruijn graph $B_{q,d}$ has vertex set $[q]^d$. It has an edge from $(v_1,\ldots,v_d)$ to $(w_1,\ldots,w_d)$ exactly when $v_{i+1}=w_i$ for every integer $i$ with $1\le i<d$. This rule allows loops.
    
    A subdigraph is path-unique if, for every positive integer $k$ and every ordered pair of vertices, there is at most one directed walk of length $k$ from the first vertex to the second. A walk is a sequence of $k+1$ vertices with an edge from each vertex to the next. Vertices of a walk may repeat.
    
    Determine the exact maximum number $\gamma(q,d)$ of edges in a path-unique subdigraph of $B_{q,d}$ for every pair $(q,d)$ of positive integers. Give a rule that yields the exact value $g(q,d)$ from the parameters. For each pair, prove that some path-unique subdigraph has $g(q,d)$ edges and that every path-unique subdigraph has at most $g(q,d)$ edges.

## Source or original work

    Jiacheng Cao, Xin Wei, and Xiande Zhang, On the bounds of maximum path-unique subgraph of de Bruijn graph, 2026, preprint version one, Section One, Problem One dot Two on page three.

## Definitions and assumptions

    The alphabet size $q$ and the dimension $d$ range independently over all positive integers. Walk uniqueness is required for every positive length $k$ and every ordered pair of vertices, including coincident endpoints.
