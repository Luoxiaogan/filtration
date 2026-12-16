# Uniqueness of stable serial knockout competitions

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Let $n=2^k$ players participate in a set $\mathcal T$ of $n-1$ balanced single-elimination tournaments. For distinct players $x,y$, let $v_T(x,y)$ be the round in which they could meet in bracket $T$, given suitable earlier results.

The competition is **stable** if, for every pair of distinct players and every round $1\le i\le k$,

$$
\left|\{T\in\mathcal T:v_T(x,y)=i\}\right|=2^{i-1}.
$$

Brackets are identified by their meeting-round functions. Two competitions are equivalent if a single permutation of the players transforms one set of brackets into the other.

## Question

For $n=2^k>8$, does there exist a stable competition inequivalent to every competition produced by the finite-field construction of Lambers, Pendavingh and Spieksma? The first case is $n=16$.

The [original paper](https://doi.org/10.1287/moor.2022.0352), *How to Design a Stable Serial Knockout Competition*, establishes existence for every power of two. The [problem database](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4399497388_p0) locates the uniqueness question in Sections 5.2 and 7 and records uniqueness for eight players. The earlier [preprint, Section 3](https://arxiv.org/pdf/2211.02513#page=8), describes the algebraic construction.

## Reported counterexample

An [anonymous note dated 29 May 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4399497388_p0/solutions/121.pdf) claims a counterexample on sixteen players. It specifies fifteen brackets using nested subspaces of $\mathbb F_2^4$ and reports meeting counts $(1,2,4,8)$ for every pair.

Its distinguishing invariant is repetition among the partitions into four-player blocks after two rounds. The note reports a repeated partition in its example and fifteen distinct partitions in the finite-field construction.

If correct, this resolves the general uniqueness question negatively. It does not classify stable competitions at larger sizes. The reported counterexample has not been independently verified here.

## Source record

- [Open Problems in OR · W4399497388_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4399497388_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0352) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4399497388_p0/solutions/121.pdf)
