# eva1aprime6x6opt · Negative thermal expansion

How negative can the thermal expansion coefficient of a structure be? The aim is to design a structure that contracts as its temperature rises. The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_eva1aprime6x6opt.html), submitted by Yoshihiro Kanno, is a minimization problem with 3,514 variables, including 836 binary and 2,678 continuous variables, and 34,872 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **$-18.10146978964996$**. The solution history reports $-18.101470$ for [solution 6](https://miplib.zib.de/downloads/solutions/eva1aprime6x6opt/6/eva1aprime6x6opt.sol.gz), submitted by Alex Fender and colleagues in January 2025. The same entry gives $-18.100995$ in the “Exact” column and a constraint violation of $5.3\times10^{-6}$. The discrepancy matters when assessing small improvements.

[LLM4MIP](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal value of $-18.101002981361386$. The [research notes](https://llm4mip.github.io/instances/details/eva1aprime6x6opt/EVIDENCE.md) credit [Peng Lin and Shaowei Cai’s solution 5](https://miplib.zib.de/downloads/solutions/eva1aprime6x6opt/5/eva1aprime6x6opt.sol.gz) for the integer pattern and describe reoptimizing the continuous variables. This numerical candidate has not been uniformly revalidated. LLM4MIP also reports a numerical lower bound of $-96.70380539695806$ from a formulation strengthened with clique inequalities. No independent certificate is reported.

One research direction is to identify groups of material choices that are individually compatible but jointly violate equilibrium. Valid inequalities excluding such combinations could strengthen the lower bound beyond what pairwise conflicts alone capture.

**Source review pending.** The submission table has different values in the reported and exact columns.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_eva1aprime6x6opt.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/eva1aprime6x6opt/6/eva1aprime6x6opt.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/eva1aprime6x6opt` or `./run.sh --modal problems/eva1aprime6x6opt`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
