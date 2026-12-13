# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Eventual periodicity of gaps in Dickson’s greedy pair-sum-avoiding sequences

## Original statement

    Let $A_k=\{a_1<\cdots<a_k\}$ be any nonempty finite set of integers. For each $n\ge k$, let $a_{n+1}$ be the least integer $x>a_n$ such that for every $1\le i,j\le n$ we have $x\ne a_i+a_j$.
    
    Must the consecutive gaps $d_m=a_{m+1}-a_m$ be eventually periodic? In other words, for every such seed, must there exist integers $M\ge1$ and $p\ge1$ such that for every $m\ge M$ we have $d_{m+p}=d_m$?

## Source or original work

    Leonard Eugene Dickson’s question, as recorded by Paul Erdős and Ronald L. Graham in Old and New Problems and Results in Combinatorial Number Theory, 1980, printed page 53.

## Definitions and assumptions

    The summands may be equal, so $i=j$ is allowed. The seed itself may contain a sum of two of its elements. The cutoff and period may depend on the seed.
