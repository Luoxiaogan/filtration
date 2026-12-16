# rocII-8-11 · Opinion control

How effectively can a campaign steer 11 voters toward a target interval in eight rounds? In each round, the campaign chooses an opinion to announce. Each voter updates their opinion by averaging opinions within their confidence radius, including the campaign’s announcement when it is close enough.

The [original research paper](https://epub.uni-bayreuth.de/id/eprint/1910/3/PS_arxiv.pdf) describes the bounded-confidence dynamics and the mixed-integer formulation. The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_rocII-8-11.html) minimizes a negated objective that rewards the number of voters in the target interval at the end of the campaign and uses distances to the interval to distinguish outcomes with the same count. It has 18,390 variables, including 18,106 binary and 284 continuous variables, and 42,374 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is $-8.739845350261154$. The submission history displays $-8.739845$ for [Edward Rothberg’s 2019 solution](https://miplib.zib.de/downloads/solutions/rocII-8-11/2/rocII-8-11.sol.gz) and reports a row violation of $1.2\times10^{-6}$.

The [LLM4MIP study](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reports a primal value of $-8.739845027008393$ and a numerical lower bound of $-11.82$. Its primal research included repairing the continuous variables while retaining Rothberg’s integer decisions. The reported lower bound remains independently unverified.

Can a campaign bring nine voters into the target interval? One direction is to exploit the preserved ordering of opinions. Each voter’s neighbors form a contiguous block. Bounding which blocks can follow one another across rounds could eliminate incompatible sequences before optimizing the campaign’s announcements.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_rocII-8-11.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/rocII-8-11/2/rocII-8-11.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/rocII-8-11` or `./run.sh --modal problems/rocII-8-11`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
