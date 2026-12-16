# Exact competitive ratios for sequential fractional procurement

> Research question under review. The scope or open status needs clarification before formalization.

A buyer must purchase one unit of a divisible commodity from $n\ge 2$ sellers arriving in a fixed order. Seller $i$ reveals a cost coefficient $C_i$ before the buyer irrevocably chooses a quantity $x_i\ge 0$. The coefficients are independent, with known distributions supported on $[\ell,u]$, where $0<\ell\le u<\infty$. There is no in-house production option.

For a real exponent $p>1$, purchasing $x_i$ costs $C_i x_i^p$. A feasible online policy uses only observations available at each purchase and satisfies $\sum_i x_i=1$. A prophet knows every coefficient before allocating demand, achieving cost

$$
\operatorname{OPT}(c)=
\left(\sum_{i=1}^n c_i^{-1/(p-1)}\right)^{1-p}.
$$

**Question.** Determine analytically, as a function of $p,n,\ell,u$, the exact worst-case competitive ratio

$$
\sup_{D=D_1\otimes\cdots\otimes D_n}
\frac{\inf_{\pi}\mathbb E_D[\sum_i C_i x_i^p]}
{\mathbb E_D[\operatorname{OPT}(C)]}.
$$

The policy may depend on $D$. This information convention matters because the [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4379646686_p0) places the policy infimum outside the distribution supremum while describing policies solely as functions of observed costs.

## Source and progress

Qin, Vardi and Wierman discuss the question in §§1.3 and 4.2 of [*Minimization Fractional Prophet Inequalities for Sequential Procurement*](https://doi.org/10.1287/moor.2021.0173). They obtain the exact value for $n=p=2$.

The [May 2026 draft](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4379646686_p0/partial_progress/82_for_80.pdf) and [June 2026 draft](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4379646686_p0/partial_progress/pipeline_final_80.pdf) report a two-seller formula for every $p>1$ and a finite-dimensional reduction for arbitrary $n$. Neither reports an analytical evaluation for general $n\ge3$. The reported results have not been independently verified here.

**Source scope.** Our snapshot contains the extracted question without a matched full paper PDF. Check the original definitions at the linked publication before using this formulation.

## Source record

- [Open Problems in OR · W4379646686_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4379646686_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2021.173) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4379646686_p0/partial_progress/82_for_80.pdf) · [Progress note 2](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4379646686_p0/partial_progress/pipeline_final_80.pdf)
