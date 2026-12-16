# cmflsp60-36-2-6 · Capacitated multi-family lot sizing

What is the minimum cost of meeting demand for several product families under shared production capacity limits? The problem is to choose when to set up production and how much to produce in each period. The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_cmflsp60-36-2-6.html), submitted by Andrea Arias, has 42,192 variables, including 2,232 binary and 39,960 continuous variables, and 6,388 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **73,891,245.38458699**. The submission history displays **73,891,245** for [Hans Mittelmann’s solution](https://miplib.zib.de/downloads/solutions/cmflsp60-36-2-6/3/cmflsp60-36-2-6.sol.gz), dated 5 February 2020, with no exact objective in the history table.

[LLM4MIP](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal of **73,891,244.22159792** and a numerical lower bound of **73,054,818.85442139**. The reported primal retains Mittelmann’s binary setup decisions and changes the continuous variables. It met the study’s $10^{-6}$ tolerance, but the small apparent improvement has not been independently established under exact feasibility. The reported lower bound also lacks independent certification.

One useful direction is to determine the minimum cost attainable with Mittelmann’s setup decisions fixed. Matching primal and dual solutions to that continuous linear program could resolve the numerical discrepancy. The resulting cost would also provide a baseline for evaluating changes to family setups across consecutive periods where production capacity is tight.

**Source review pending.** LLM4MIP reports a lower numerical objective than the MIPLIB reference. The two require a common check.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_cmflsp60-36-2-6.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/cmflsp60-36-2-6/3/cmflsp60-36-2-6.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/cmflsp60-36-2-6` or `./run.sh --modal problems/cmflsp60-36-2-6`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
