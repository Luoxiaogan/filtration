# Mitigating privacy externalities in data markets

> Research question under review. The scope or open status needs clarification before formalization.

When people sell correlated data, a buyer can learn about individuals who decline to participate. This weakens the incentive to withhold information. Even people who value privacy highly may therefore agree to sell their data for relatively little compensation.

**Research question.** What regulatory or market-design interventions can reduce the effects of information leakage on participation incentives and compensation in data marketplaces?

Liao, Su, Ziani, Wierman and Huang pose this question in [Section 5 of their preprint](https://arxiv.org/pdf/2105.14262#page=15), published as [*The Privacy Paradox and Optimal Bias–Variance Trade-offs in Data Acquisition*](https://doi.org/10.1287/moor.2023.0022). Their model considers a budget-constrained analyst purchasing data for statistical estimation. The analyst chooses selection probabilities and payments that encourage truthful reporting of privacy costs. Correlation within and across groups creates privacy losses even for nonparticipants.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4390763638_p0) introduces an abstract class of interventions $\mathcal R$. Neither the extraction nor the original question specifies a common measure of improvement or a required guarantee.

A [corrected progress note dated June 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4390763638_p0/partial_progress/106.pdf) examines one possible approach. Suppose an intervention reduces nonparticipant privacy loss from $g_i$ to $\ell_i$ in group $i$. Holding the participation cutoff $\hat c_i$ and selection probability $A_i(c)>0$ fixed, the note reports that the payment conditional on selection increases by

$$
\frac{g_i(\hat c_i)-\ell_i(\hat c_i)}{A_i(c)}.
$$

This comparison identifies a budget consequence of protecting nonparticipants. A remaining design challenge is to construct an enforceable intervention, establish how it changes inference about nonparticipants, and connect that change to economic privacy losses while retaining useful statistical information.

## Source record

- [Open Problems in OR · W4390763638_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4390763638_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0022) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4390763638_p0/partial_progress/106.pdf)
