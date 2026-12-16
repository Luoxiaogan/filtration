# Improving the regret bound for the offset algorithm

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

In [Regret Minimization with Noisy Observations](https://doi.org/10.1145/3580507.3597789), Mohammad Mahdian, Jieming Mao and Kangning Wang study how to select a single item when its observed value is noisy. Their [Section 8, page 17](https://arxiv.org/pdf/2207.09435#page=17) asks whether their approximation guarantee can be improved.

## Question

There are $n$ items with unknown values $v_i\in\mathbb R$. The observations are $s_i=v_i+a_i$, where the noises are independent, have known mean-zero distributions $A_i$, and satisfy $\sup_{x\ge0}x\Pr(|a_i|\ge x)<\infty$.

For a possibly randomized selection rule $M$, define

$$
R(M;A)=\sup_{v\in\mathbb R^n}
\left(\max_i v_i-\mathbb E[v_{M(s,A)}]\right),
\qquad
\mathrm{OPT}(A)=\inf_M R(M;A).
$$

The expectation includes both observation noise and the rule's randomness.

For $X\sim D$, let $\theta(D)$ minimize over $t\in\mathbb R$ the expression

$$
\max\left\{
\sup_{u>0}u\Pr(X\le t-u),
\sup_{u>0}u\Pr(X\ge t+u)
\right\}.
$$

The algorithm $\mathrm{Offset}_\theta$ selects an item maximizing $s_i-\theta(A_i)$.

Does there exist a universal $c<57000$ such that, for every $n$ and every admissible $A$,

$$
R(\mathrm{Offset}_\theta;A)\le c\,\mathrm{OPT}(A)?
$$

The original paper establishes $57000$ in Theorem 6.11 and gives examples approaching a ratio of $2$ in Section 7. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383558051_p0) interprets the question as seeking any strict improvement.

## Reported progress

An [AI-generated solution report dated 21 August 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383558051_p0/solutions/13.pdf) claims a factor of $6508$ for the same algorithm. It strengthens a lower bound on optimal regret in an auxiliary instance with one noiseless item. If correct, this answers the stated question while leaving the sharp constant undetermined. The claim has not been independently verified here.

## Source record

- [Open Problems in OR · W4383558051_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383558051_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597789) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383558051_p0/solutions/13.pdf)
