# Integrality gap of the time-indexed LP for AND/OR scheduling

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Felix Happach and Andreas S. Schulz ask in [Section 7](https://arxiv.org/pdf/2001.07011#page=22) of [Approximation Algorithms and Linear Programming Relaxations for Scheduling Problems Related to Min-Sum Set Cover](https://doi.org/10.1287/moor.2023.1368) whether stronger integrality-gap bounds are possible for their time-indexed relaxation. They also ask whether their approximation analyses are tight.

## Problem

Schedule jobs $N=A\sqcup B$ nonpreemptively on one machine to minimize $\sum_j w_jC_j$, where $C_j$ is the completion time and weights are nonnegative. AND-arcs within either class require every predecessor to finish before its successor starts. Each $b\in B$ with a nonempty OR-predecessor set $P(b)\subseteq A$ must wait for at least one member of $P(b)$.

Consider [Section 2, LP (1)](https://arxiv.org/pdf/2001.07011#page=7), with $p_j\in\{0,1\}$. It assigns fractional completion times subject to machine capacity and cumulative precedence constraints.

For each integer $d\ge1$, determine the supremum

$$
g(d)=\sup_{\substack{I:\ |P(b)|\le d\ \forall b\in B\\ \mathrm{LP}(I)>0}}
\frac{\mathrm{OPT}(I)}{\mathrm{LP}(I)}.
$$

The paper's randomized $\alpha$-point analysis gives $g(d)\le 2d$. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4377821221_p0) requests the sharp bound and also discusses general processing times, for which the paper uses a different interval-indexed relaxation.

## Reported progress

A [May 2026 manuscript](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4377821221_p0/partial_progress/78.pdf) and an [August 2026 solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4377821221_p0/solutions/78.pdf) claim $g(d)=2d$. Their construction uses all $d$-subsets of unit jobs as OR-predecessor sets, with zero-time successors linked by AND-arcs to a terminal job.

The August report separately claims asymptotically tight rounding for some optimal LP solutions and legal tie-breaking choices. Its recorded verdict is rejected. These claims await independent assessment and do not establish the same lower bound for exclusively unit-time jobs.

## Source record

- [Open Problems in OR · W4377821221_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4377821221_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.1368) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4377821221_p0/solutions/78.pdf) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4377821221_p0/partial_progress/78.pdf)
