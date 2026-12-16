# Impartial selection with one nomination

> [Lean draft](Statement.lean) · AI-generated. Compiled with Lean 4.36.0. Awaiting mathematical review.

## Question

Each of $n\ge 2$ participants nominates exactly one other participant. A profile $G$ is therefore a directed graph with outdegree one at every vertex and no self-loops. Write $d_G(i)$ for the number of nominations received by participant $i$ and $\Delta(G)=\max_i d_G(i)$.

A randomized rule selects one winner, assigning probability $p_i(G)$ to participant $i$. The rule is **impartial** if changing only the nomination made by $i$ leaves $p_i(G)$ unchanged.

Can impartial rules achieve an asymptotic worst-case approximation ratio of $3/4$?

More precisely, for every $\varepsilon>0$, does there exist an integer $N\ge 2$ such that for every $n\ge N$ there is an impartial rule satisfying

$$
\sum_{i=1}^{n}p_i(G)d_G(i)
\ge \left(\frac34-\varepsilon\right)\Delta(G)
$$

for every profile $G$ on $n$ participants?

## Source and progress

Cembrano, Fischer and Klimm ask this question in [Section 5, p. 14](https://arxiv.org/pdf/2305.09998#page=14) of [*Improved Bounds for Single-Nomination Impartial Selection*](https://doi.org/10.1287/moor.2024.0431). They establish a uniform guarantee of $2105/3147$ and upper bounds converging to $3/4$. The [Open Problems in Operations Research entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411023035_p0) expresses the question using a limit inferior.

A [May 2026 research note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411023035_p0/partial_progress/13.pdf) reports a guarantee of $3/4-3/(4n)$ when $\Delta(G)=2$ and an asymptotic guarantee of $12421/18558$ across all profiles. A [June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411023035_p0/partial_progress/pipeline_final_13.pdf) reports exact optima through seven participants and identifies a limitation of the published upper-bound argument. Neither note claims to settle the asymptotic question.

## Modeling choices

The rule may depend on $n$ and $\varepsilon$. It must work simultaneously on every legal profile, including those with arbitrarily large maximum indegree. No symmetry or computational efficiency requirement is imposed.

## Source records

- [Open Problems in OR · W4411023035_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411023035_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0431) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411023035_p0/partial_progress/13.pdf) · [Progress note 2](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411023035_p0/partial_progress/pipeline_final_13.pdf)
- [Open Problems in OR · W4383558145_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383558145_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597693) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383558145_p0/partial_progress/15.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/impartial-selection` or `./run.sh --modal problems/impartial-selection`. The image attempts to build the draft.
