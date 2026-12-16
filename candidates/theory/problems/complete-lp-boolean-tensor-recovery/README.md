# Recovery guarantees for the complete LP in Boolean tensor factorization

> Research question under review. The scope or open status needs clarification before formalization.

Let $\bar W=\bar x\otimes\bar y\otimes\bar z$ be a planted binary tensor of dimensions $n\times m\times\ell$. Independently flip each entry with probability $p$. An adversary may then correct any subset of the flipped entries, producing the observation $G$.

Del Pia and Khajavirad introduce a linear programming relaxation with shared variables for pairwise products and variables $w_{ijk}$ for triple products. Its objective is the relaxed Hamming distance

$$
\sum_{g_{ijk}=0}w_{ijk}+\sum_{g_{ijk}=1}(1-w_{ijk}).
$$

**Question.** Under what conditions on $p$, the three planted factor densities and dimension growth does the complete LP uniquely recover the planted solution with probability tending to one, uniformly over monotone corrections?

The question originates in [Section 1.4](https://arxiv.org/pdf/2202.07053#page=4) of [Rank-One Boolean Tensor Factorization and the Multilinear Polytope](https://doi.org/10.1287/moor.2022.0201). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4400454886_p0) expands this into a threshold characterization.

**Formulation matters.** The [displayed complete LP in Section 3.1](https://arxiv.org/pdf/2202.07053#page=7) retains different inequalities according to the observed entry. The unreduced formulation imposes every local convex-hull inequality at every triple.

A [June 2026 correction note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4400454886_p0/partial_progress/123.pdf) reports that the displayed LP can fit a single false positive outside all three planted supports exactly. It consequently claims semi-random recovery failure with high probability whenever $p$ times the product of the three complement sizes diverges.

For the unreduced LP, the note reports inheritance of the flower LP guarantee. Establishing a stronger sufficient condition for that formulation would address the improvement suggested by the original experiments.

## Source record

- [Open Problems in OR · W4400454886_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4400454886_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0201) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4400454886_p0/partial_progress/123.pdf)
