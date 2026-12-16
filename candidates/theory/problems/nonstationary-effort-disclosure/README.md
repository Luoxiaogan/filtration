# Optimal disclosure with quality-dependent completion rates

> Research question under review. The scope or open status needs clarification before formalization.

A principal privately observes the quality $q\geq 0$ of a task, drawn from a continuous distribution $F$ with finite mean. Conditional on $q$, completion occurs at exponential rate $\lambda(q)>0$. An agent works at flow cost $c>0$ and can quit irreversibly at any time. Completion rewards the agent with $q$ and the principal with a bonus $b(q)$ bounded above and away from zero. Their respective discount rates are $r,r_p>0$.

The principal commits in advance to a possibly randomized disclosure policy. It recommends continuing until a quality-dependent deadline $D\in[0,\infty]$, then quitting if the task remains unfinished. For a given quality and deadline, the expected payoffs are

$$
U(q,D)=\frac{\lambda(q)q-c}{r+\lambda(q)}
\left(1-e^{-(r+\lambda(q))D}\right),
$$

$$
W(q,D)=\frac{\lambda(q)b(q)}{r_p+\lambda(q)}
\left(1-e^{-(r_p+\lambda(q))D}\right).
$$

**Question.** When $\lambda(q)$ varies with quality, characterize in closed form a policy maximizing $\mathbb E[W(q,D)]$ subject to the agent finding it optimal to follow the recommendations at every relevant history. Beliefs must account for both disclosures and the absence of completion.

Chang Liu identifies this research direction in [*Motivating Effort with Information about Future Rewards*](https://doi.org/10.1145/3490486.3538319), specifically [Table 1](https://arxiv.org/pdf/2110.05643#page=5) and [Section 6](https://arxiv.org/pdf/2110.05643#page=30).

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3207326278_p0) links an [August 2026 partial-progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3207326278_p0/partial_progress/17.pdf). It proposes a dual characterization but leaves the general policy in terms of model primitives unresolved.

## Source record

- [Open Problems in OR · W3207326278_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3207326278_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3490486.3538319) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3207326278_p0/partial_progress/17.pdf)
