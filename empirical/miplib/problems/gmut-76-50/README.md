# gmut-76-50 · Timber harvest scheduling

How much net timber revenue can a forest generate over seven planning periods? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_gmut-76-50.html) minimizes negative net revenue. It has 68,865 variables, including 68,859 binary variables, and 2,586 constraints.

A schedule selects individual management units or groups of units for harvesting. Each unit can be harvested at most once. The schedule must limit clearcut area, keep successive harvest volumes within prescribed ratios and leave the forest above a minimum area-weighted average age.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **$-14{,}171{,}897.4814$**. The solution history credits [solution 4](https://miplib.zib.de/downloads/solutions/gmut-76-50/4/gmut-76-50.sol.gz) to Barry Zhang, Tianyi Peng and Elle Najt. Its rounded objective and exact columns display $-14{,}171{,}897$ and $-14{,}171{,}898$, respectively.

The September [LLM4MIP research notes](https://llm4mip.github.io/instances/details/gmut-76-50/source.md) from Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of $-14{,}171{,}397.8275$ for [solution 1](https://miplib.zib.de/downloads/solutions/gmut-76-50/1/gmut-76-50.sol.gz) and no new global lower bound. The authors found eleven nonintegral binary entries in [solution 2](https://miplib.zib.de/downloads/solutions/gmut-76-50/2/gmut-76-50.sol.gz). Rounding them and recomputing harvest volumes violated the first lower-flow constraint.

One direction is to search for coordinated changes across adjacent periods around solution 4. LLM4MIP found that all 216 columns distinguishing the first two schedules belonged to one connected conflict component. Jointly rescheduling overlapping groups could preserve harvest flows while improving revenue where small exchanges failed.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_gmut-76-50.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/gmut-76-50/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/gmut-76-50/4/gmut-76-50.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/gmut-76-50` or `./run.sh --modal problems/gmut-76-50`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
