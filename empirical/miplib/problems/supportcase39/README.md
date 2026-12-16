# supportcase39 · Projector mask optimization

How low can the objective of this mixed-integer minimization problem go? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_supportcase39.html) has 1,025 variables, including 1,024 integers and one continuous variable, and 16,384 constraints with 398,774 nonzero coefficients.

MIPLIB traces the instance to the IBM developerWorks forum and lists its application as unknown. [LLM4MIP](https://llm4mip.github.io/instances/details/supportcase39/source.md) reconstructs it as a pixel-blending problem for additive manufacturing. A sparse Gaussian kernel maps a $32\times32$ grid of integer projector controls onto a $128\times128$ target image. The [structural evidence](https://llm4mip.github.io/instances/details/supportcase39/EVIDENCE.md) connects the target to the dragon example in [Zhou, Chen and Waltz (2009)](https://researchconnect.buffalo.edu/en/publications/optimized-mask-image-projection-for-solid-freeform-fabrication-2/).

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **$-1085085.091226925$**. Its submission history displays $-1085085$ for both the November and December submissions. Those rounded entries alone cannot distinguish their objectives.

LLM4MIP researchers Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of $-1085083.85682057046$, improving an earlier MIPLIB reference. Their root relaxation produced a reported lower bound of $-1085325.230699$. This bound has not been independently verified here.

The team found three improving moves in $11\times11$ windows along the target boundary after smaller windows yielded none. A promising next step is to search irregular groups of controls whose Gaussian footprints overlap the same nearly tight constraints. Such groups could capture coordinated changes across window edges. A feasible objective below the v38 value would improve the published reference.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_supportcase39.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/supportcase39/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/supportcase39/5/supportcase39.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/supportcase39` or `./run.sh --modal problems/supportcase39`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
