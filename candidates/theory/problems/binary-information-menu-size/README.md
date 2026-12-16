# Optimal menu size for selling information in two states

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Bergemann, Cai, Velegkas and Zhao ask in [*Is Selling Complete Information (Approximately) Optimal?*](https://doi.org/10.1145/3490486.3538304) whether the number of options needed to maximize revenue grows at most linearly with the number of available actions. They pose the question in [Section 1.1](https://arxiv.org/pdf/2202.09013#page=3) and discuss the obstacle in [Section 4.1](https://arxiv.org/pdf/2202.09013#page=11).

## Question

A buyer faces two possible states and $m\geq 3$ actions, with payoffs specified by a matrix $U\in\mathbb R^{2\times m}$. The buyer privately knows the probability $\theta$ of the first state, drawn from a known distribution $F$ on $[0,1]$.

The seller offers experiments at posted prices. Each experiment specifies a distribution of signals conditional on each state. After observing a signal, the buyer chooses an action optimally. The buyer may also decline to purchase information.

Does a universal constant $C$ exist such that every environment admits a revenue-maximizing, incentive-compatible and individually rational menu with at most $Cm$ distinct experiment-price pairs? Alternatively, can the minimum size of an optimal menu grow superlinearly?

The original paper establishes a worst-case linear lower bound. Lemma 7 gives an upper bound of $3m-1$ options for a relaxation in which deviations must follow the recommended actions. Full incentive compatibility allows buyers to reinterpret signals after choosing another option.

## Reported progress

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4226352527_p0) has an associated [AI-generated solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4226352527_p0/solutions/19.pdf) dated 24 August 2026. Its Theorem 1 claims that for every $N\geq2$, three nonredundant actions and $N$ buyer types suffice to require exactly $N$ optimal menu entries under weak incentive compatibility, excluding the outside option. If correct, this rules out any finite bound depending only on the action count. The claim has not been independently verified here.

## Source record

- [Open Problems in OR · W4226352527_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4226352527_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3490486.3538304) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4226352527_p0/solutions/19.pdf)
