# supportcase23 · Mixed binary optimization

How small can the objective of this mixed binary minimization problem be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_supportcase23.html) has 24,275 variables, including 6,250 binary and 18,025 continuous variables, and 40,502 constraints. Michael Winkler submitted the model, which was collected from the Gurobi forum. Its application is unknown.

As of 16 December 2026, MIPLIB lists the problem as open. MIPLIB v38 lists a primal objective of $-12160.69003057181$. The solution history displays $-12160.69$ for [Caihua Chen’s submission](https://miplib.zib.de/downloads/solutions/supportcase23/4/supportcase23.sol.gz) of 6 December 2026 and leaves its exact objective column blank.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/supportcase23/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal objective of approximately $-12160.659354160929$ after repairing a published MIPLIB solution using exact arithmetic. Their search found no substantive improvement over that repaired solution.

LLM4MIP reports a numerical lower bound of $-12345.87023419769$. Separately, the authors report a weaker lower bound of $-12426.92156976$ from an independently replayed rational branch certificate. The numerical bound remains uncertified.

One direction is to strengthen the rational branch partition. The authors identified dominated time-indexed binary variables and retained decisions shared across scenarios. Branching on these shared decisions and deriving tighter inequalities for the resulting scenario subproblems could bring the rational lower bound closer to the numerical one.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_supportcase23.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/supportcase23/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/supportcase23/4/supportcase23.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/supportcase23` or `./run.sh --modal problems/supportcase23`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
