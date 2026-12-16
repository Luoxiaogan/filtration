# Filtration

Open problems in operations research, with a research environment for each one.

| Problem | Open question |
| --- | --- |
| [MIPLIB · liu](empirical/miplib/liu/) | Can a circuit layout cost less than 1,076? Can this value be proved optimal? |
| [Single-nomination impartial selection](theory/problems/impartial-selection/) | Can impartial selection approach a 3/4 guarantee as the population grows? |

## Start a research session

Install Python 3 and Docker for local work. For [Theory](theory/), start from the repository root and select a problem.

```sh
cd theory
./run.sh --local problems/impartial-selection
```

For the empirical layout problem, run the following from the repository root.

```sh
cd empirical/miplib/liu
./run.sh --local
```

This builds the image and opens a shell with network access. The launcher adds no local time or CPU limits. Save files under `/work` to keep them in the local workspace after exit.

For a remote CPU sandbox, install the [Modal Python SDK](https://modal.com/docs/guide) in a Python 3.11+ environment and authenticate with `python3 -m modal setup`. For the layout problem, run the following from `empirical/miplib/liu/`.

```sh
./run.sh --modal --cpu 4 --memory 16GiB --timeout 2h
```

The default request is 8 physical cores and 32 GiB of RAM with a 24-hour session limit. Bare memory values are MiB and bare times are seconds. [Modal charges](https://modal.com/pricing) apply, including for requested resources while idle. Exit the shell to terminate the sandbox. Remote `/work` uses a named Modal volume, separate from local files. For example, retrieve a saved solution with `modal volume get filtration-liu answer.sol .`.

Keep drafts and experiments in `/work`. The problem directories hold the questions and their environments.
