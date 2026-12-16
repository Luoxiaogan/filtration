# rfds-4-days · Flight scheduling

How should 14 aircraft be scheduled over four days to satisfy passenger demand while minimizing operating costs and violations of priority requests?

The anonymized [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_rfds-4-days.html) divides the planning horizon into 96 hourly periods. Each aircraft has 14 possible states, either in flight or at one of 13 locations. The minimization model has 2,184,028 variables, including 190,080 binary variables, and 1,766,257 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its version 38 primal objective is $-1129915.8646$. The solution history displays the rounded value $-1129916$ for [Mars Davletshin’s submission](https://miplib.zib.de/downloads/solutions/rfds-4-days/5/rfds-4-days.sol.gz) of 2 October 2024.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/rfds-4-days/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal objective of $-1129915.8646$ that passed their original-model feasibility check. They also report a numerical lower bound of $-1146278.6542107703$, with an important qualification. The same solver run produced a candidate that violated an original constraint by more than one million. The authors rejected that candidate and excluded the dual result from their improvement counts. An independent run reported a weaker numerical lower bound of $-1147434.3976039088$. Neither bound establishes optimality.

One research direction is to derive a lower bound by relaxing the constraints that couple aircraft through passenger demand. Can the resulting single-aircraft scheduling problems yield a bound that can be independently validated against the original model?

This instance has over a million variables. Plan for high RAM usage before loading the model.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_rfds-4-days.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/rfds-4-days/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/rfds-4-days/5/rfds-4-days.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/rfds-4-days` or `./run.sh --modal problems/rfds-4-days`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
