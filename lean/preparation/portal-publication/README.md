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

## Source attribution

Authors: Leonard Eugene Dickson

Location: Erdős and Graham, Old and New Problems and Results in Combinatorial Number Theory, printed page 53, the paragraph beginning “The following old problem of Dickson”.

Erdős and Graham record and attribute the question to Leonard Eugene Dickson. Zhiheng Li, with assistance from GPT-5.6 Sol, gives a 21-element positive-integer seed with nonperiodic consecutive gaps and proves the construction in Lean. The same seed disproves the assertion for arbitrary integer seeds.

Previous manuscript commit: `da476ba189199647badce53cbaf99da78469baf8`

## 中文题名

狄克森贪心避二元和数列的相邻差是否最终周期

## 中文题面

任取非空有限整数集 $A_k=\{a_1<\cdots<a_k\}$。对每个 $n\ge k$，令 $a_{n+1}$ 为满足下述条件的最小整数 $x>a_n$。对所有 $1\le i,j\le n$，都有 $x\ne a_i+a_j$。

相邻差 $d_m=a_{m+1}-a_m$ 是否总是最终周期的？也就是说，是否对每个这样的初始集，都存在整数 $M\ge1$ 和 $p\ge1$，使得对所有 $m\ge M$ 都有 $d_{m+p}=d_m$？

## 中文假设

两个加数可以相等，即允许 $i=j$。初始集中可以有某一项等于其中两项之和。周期起点和周期长度可以依赖于初始集。

## 中文来源说明

伦纳德·尤金·狄克森提出的问题，见保罗·埃尔德什与罗纳德·格雷厄姆《组合数论中的新旧问题与结果》（1980 年）印刷第 53 页。
