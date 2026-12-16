# lr1dr12vc10v70b-t360 · Maritime inventory routing

What is the minimum cost of routing vessels and managing port inventories over 360 periods? This [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_lr1dr12vc10v70b-t360.html) belongs to Group 2 of [MIRPLib](https://mirplib.scl.gatech.edu/instances). The original model has 193,525 variables, including 90,670 binary, 93,480 general integer and 9,375 continuous variables, and 56,160 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. MIPLIB v38 lists a primal objective of **989795.604520138**. The solution history displays **989795.6** for the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/lr1dr12vc10v70b-t360/6/lr1dr12vc10v70b-t360.sol.gz) dated 9 November 2026.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/lr1dr12vc10v70b-t360/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a feasible objective of **999429.32494537874570974** and a numerical global lower bound of **985808.9916935659**. The authors separately report an exact lower bound of approximately $985662.423026476$ from an exhaustive split on an integer count. Neither bound has been independently checked here.

Can a finer partition of the integer counts strengthen the lower bound? One direction is to identify which of the two existing branches gives the weaker bound, subdivide that branch and derive a valid lower bound for each resulting case. The minimum across all cases would give a global lower bound. On the primal side, any feasible routing and inventory plan costing less than $989795.604520138$ would improve the MIPLIB reference.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_lr1dr12vc10v70b-t360.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/lr1dr12vc10v70b-t360/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/lr1dr12vc10v70b-t360/6/lr1dr12vc10v70b-t360.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/lr1dr12vc10v70b-t360` or `./run.sh --modal problems/lr1dr12vc10v70b-t360`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
