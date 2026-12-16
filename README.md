# Filtration

Open problems in operations research, with research environments for humans and AI agents.

| Collection | Where to start |
| --- | --- |
| [Empirical · MIPLIB](empirical/miplib/) | 164 instances. Find a first feasible point, improve a solution, or tighten a bound. |
| [Theory](theory/) | 12 questions with papers and progress notes. Ten include Lean drafts. |

## Try a problem

Pick a question and give its directory to your agent. For example, copy the following after cloning this repository.

> Read `empirical/miplib/problems/liu/README.md` and the linked sources. Summarize what is known and what remains open. Propose one approach. Ask me before spending compute, then save your work under `/work` in the chosen sandbox.

For local Docker, install Python 3 and Docker, start the engine and run one of the following from the repository root.

```sh
./empirical/miplib/run.sh --local problems/liu
./theory/run.sh --local problems/impartial-selection
```

Both commands build an image and open a networked shell. Local Lean sessions default to 2 CPUs and 5 GiB of memory. Set an optional time limit with `--timeout 2h` and keep a stopped container with `--keep`. Files under `/work` persist in the collection’s `work/<problem-id>/` directory. The first build downloads dependencies.

## Use a remote CPU sandbox

Install the [Modal Python SDK](https://modal.com/docs/guide) in a Python 3.11+ environment and authenticate with `python3 -m modal setup`. For example, run

```sh
./empirical/miplib/run.sh --modal problems/liu --cpu 4 --memory 16GiB --timeout 2h
```

The default request is 8 physical cores and 32 GiB of RAM with a 24-hour session limit. Bare memory values are MiB and bare times are seconds. [Modal charges](https://modal.com/pricing) apply, including for requested resources while idle. Exit the shell to terminate the sandbox. Remote `/work` uses a named Modal volume, separate from local files. Retrieve a saved solution with `modal volume get filtration-liu answer.sol .`.

## About the collection

The research notes and formal statements are AI-assisted drafts. Published values, solution claims and open status require independent review. The [candidates directory](candidates/) holds records outside the selected collections, including unverified solution reports. We compiled all 10 Lean statements with Lean 4.36.0. This checks that Lean accepts the definitions and leaves the conjectures open for proof or disproof. We have not run the empirical solvers or replayed their certificates for this release.

We thank the [MIPLIB](https://miplib.zib.de/) contributors, [LLM4MIP](https://llm4mip.github.io/) authors Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, and [Open Problems in Operations Research](https://ai-in-math-or.github.io/open-problems-in-or/) authors Eric Fithian, Rad Niazadeh and Pranav Nuti. Each entry links to its sources.
