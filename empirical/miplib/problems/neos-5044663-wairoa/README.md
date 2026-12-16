# neos-5044663-wairoa · Mixed-integer minimization

Can a strictly feasible solution have objective below **4,654,500**? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-5044663-wairoa.html) has 63,540 variables, including 44,513 integer and 19,027 continuous variables, and 21,479 constraints. MIPLIB identifies it as a NEOS submission from Hans Mittelmann without specifying the application.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **4,654,484.555290672**. The solution history rounds the [January 2025 submission](https://miplib.zib.de/downloads/solutions/neos-5044663-wairoa/3/neos-5044663-wairoa.sol.gz) to 4,654,485, records a constraint violation of $4.4\times10^{-5}$ and gives 4,654,500 in the Exact column. Edward Rothberg’s September 2020 submission also has an exact-column value of 4,654,500.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-5044663-wairoa/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report that the published vector fails strict feasibility. Repairing it gives **4,654,500**. Their path recombination and neighborhood searches found no improvement.

LLM4MIP reports a numerical lower bound of **4,654,300** and a separate exact certificate for **4,654,200**. The [supporting evidence](https://llm4mip.github.io/instances/details/neos-5044663-wairoa/EVIDENCE.md) has not been independently checked here.

The authors report that feasible objective values lie on a lattice with spacing 100. This suggests targeting the cutoff $z\leq 4{,}654{,}400$. A strictly feasible solution there would improve the repaired primal. An exact infeasibility proof for that cutoff, together with the lattice argument and a verified repaired solution, would establish optimality.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-5044663-wairoa.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-5044663-wairoa/source.md) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/neos-5044663-wairoa/3/neos-5044663-wairoa.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-5044663-wairoa` or `./run.sh --modal problems/neos-5044663-wairoa`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
