# bharat · Fuel use optimization

How little fuel can a forward operating base use while satisfying all the constraints of the model? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_bharat.html), submitted by Gavin Goodall, is a mixed-integer linear minimization problem with 590,519 variables, including 122,614 binary and 467,905 continuous variables, and 1,299,953 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its version 38 primal value is **3,922,741.676168655**. The solution history displays a rounded objective of **3,922,742** for [Ed Rothberg’s submission](https://miplib.zib.de/downloads/solutions/bharat/8/bharat.sol.gz) dated 16 November 2026. The history also records a maximum row violation of $10^{-6}$ for that submission.

In September 2026, the [LLM4MIP research team](https://llm4mip.github.io/instances/details/bharat/source.md), including Madeleine Udell, reported a primal value of **4,012,280.088217262** and a global dual lower bound of **3,850,713.469655116**. The team used a weekly Lagrangian decomposition covering all 54 blocks, together with feasible-solution repair and search. The reported lower bound has not been independently verified here.

Can a feasible solution improve on the MIPLIB primal, or can a stronger lower bound narrow the remaining gap? One direction is to investigate which constraints linking consecutive weeks contribute most to the looseness of the Lagrangian relaxation. Keeping selected pairs of weeks together could strengthen the lower bound while preserving much of the decomposition. The benefit would need to be established against the additional cost of solving larger subproblems.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_bharat.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/bharat/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/bharat/8/bharat.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/bharat` or `./run.sh --modal problems/bharat`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
