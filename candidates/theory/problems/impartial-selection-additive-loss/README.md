# Optimal additive loss for impartial selection

> Natural-language research question. A faithful formalization is pending.

Among $n\ge 2$ individuals, each may nominate one other individual or abstain. A deterministic mechanism selects at most one individual and may decline to select anyone. It is **impartial** if changing an individual's ballot alone cannot change whether that individual wins.

For a ballot profile $x$, let $d_v(x)$ count the nominations received by $v$, and let $\Delta(x)=\max_v d_v(x)$. Write $\bot$ for no selection and set $d_\bot(x)=0$.

Define the optimal worst-case additive loss by

$$
L_n^*=\min_{f\text{ deterministic and impartial}}
\max_x\bigl(\Delta(x)-d_{f(x)}(x)\bigr).
$$

**Question.** Determine $L_n^*$ as a function of $n$. In particular, what is its asymptotic order of growth?

Cembrano, Fischer, Hannon and Klimm pose the gap-closing question at the [end of Section 3](https://arxiv.org/pdf/2205.08979#page=20) of [Impartial Selection with Additive Guarantees via Iterated Deletion](https://doi.org/10.1145/3490486.3538294). Their Theorem 4 gives the lower bound

$$
L_n^*\ge
\begin{cases}
1 & n=2,3,\\
2 & 4\le n\le9,\\
3 & n\ge10.
\end{cases}
$$

Their twin threshold construction gives $L_n^*\le\sqrt{7.25n}$, with better guarantees available by optimizing its thresholds for particular $n$.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285089261_p0) asks more broadly for improvements in either direction. An [August 2026 partial-progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285089261_p0/partial_progress/21.pdf) claims $L_7^*=2$ and the improved universal bound

$$
L_n^*\le\left\lceil\frac{\sqrt{8n+1}-3}{2}\right\rceil.
$$

These claims have not been independently verified here. The report leaves the values for eight and nine individuals undetermined, along with the general asymptotic question.

## Source record

- [Open Problems in OR · W4285089261_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285089261_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3490486.3538294) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285089261_p0/partial_progress/21.pdf)
