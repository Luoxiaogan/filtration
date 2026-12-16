# ramos3 · Ternary covering codes

How few seven-digit ternary words can cover every word in $\{0,1,2\}^7$ within Hamming distance one? This minimum is the covering number $K_3(7,1)$.

[MIPLIB 2017](https://miplib.zib.de/instance_details_ramos3.html) describes `ramos3` as a set covering problem from product manufacturing. The model has 2,187 binary variables, 2,187 constraints and 32,805 nonzero coefficients. Each variable selects a word, and each constraint requires a word to be covered. The objective is to minimize the number selected. Each selected word covers itself and 14 neighbors, giving the elementary lower bound $\lceil 2187/15\rceil=146$.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **186.0**. Its submission history records successive objectives of 220, 195, 192 and 186. Yuya Hattori submitted the [186-word cover](https://miplib.zib.de/downloads/solutions/ramos3/4/ramos3.sol.gz) in October 2022 using [weighted local search exploiting variable associations](https://doi.org/10.1016/j.ejor.2017.05.025).

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/ramos3/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **186** and a lower bound of **156** from the covering-code literature. The lower bound has not been independently verified here.

LLM4MIP also reports ruling out improvements within seven binary variable changes of Hattori’s cover. Its search within nine changes was inconclusive. A natural next step is to investigate exchanges that remove five selected words and add four, concentrating on groups whose newly uncovered points can share replacement centers. Such an exchange would yield a cover of size 185.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ramos3.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ramos3/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/ramos3/4/ramos3.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ramos3` or `./run.sh --modal problems/ramos3`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
