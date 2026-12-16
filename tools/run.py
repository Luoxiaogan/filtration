"""Start a research shell locally or on Modal."""
import argparse
from pathlib import Path
import re
from tempfile import TemporaryDirectory
import shutil
import subprocess
import sys


def quantity(text, units):
    text = text.lower()
    for unit, multiplier in units.items():
        if text.endswith(unit):
            return int(text[:-len(unit)]) * multiplier
    return int(text)


def local(name, dockerfile, candidate, context, work):
    if not shutil.which("docker"):
        sys.exit("Install Docker and start its engine before using --local.")
    if candidate:
        if not candidate.is_file():
            sys.exit("--check requires an existing solution in a supported empirical problem.")
        name += "-check"
        dockerfile = context / "tests/Dockerfile"
        dest = "/answer.sol.gz" if candidate.suffix == ".gz" else "/answer.sol"
        args = ["--network=none", "--read-only", "-v", f"{candidate.resolve()}:{dest}:ro", name, dest]
    else:
        work.mkdir(parents=True, exist_ok=True)
        args = ["-it", "-v", f"{work.resolve()}:/work", name, "bash"]
    subprocess.run(["docker", "build", "-t", name, "-f", dockerfile, str(context)], check=True)
    return subprocess.call(["docker", "run", "--rm", *args])


def remote(name, dockerfile, options, context):
    if sys.version_info < (3, 11):
        sys.exit("Modal mode needs Python 3.11 or newer.")
    import tomllib
    try:
        import modal
    except ImportError:
        sys.exit("Install modal in your Python environment and run python3 -m modal setup.")
    config = context / "problem.toml"
    defaults = tomllib.loads(config.read_text()).get("modal", {}) if config.exists() else {}
    cpu = options.cpu if options.cpu is not None else defaults.get("cpu", 8)
    memory = options.memory if options.memory is not None else defaults.get("memory_mib", 32768)
    seconds = options.timeout if options.timeout is not None else defaults.get("timeout_seconds", 86400)
    if cpu <= 0 or memory <= 0 or not 1 <= seconds <= 86400:
        sys.exit("Choose positive CPU and memory and a timeout of 1s to 24h.")
    print(f"Modal: {cpu} cores, {memory} MiB, {seconds}s. Save files under /work on volume {name}.")
    with modal.enable_output():
        app = modal.App.lookup("filtration", create_if_missing=True)
        image = modal.Image.from_dockerfile(str(context / dockerfile), context_dir=str(context))
        volume = modal.Volume.from_name(name, create_if_missing=True)
        box = modal.Sandbox.create(
            "sleep", "infinity", app=app, image=image, cpu=cpu, memory=memory,
            timeout=seconds, volumes={"/work": volume},
        )
        try:
            shell = box.exec("bash", "-i", workdir="/app" if dockerfile == "Dockerfile" else "/work", pty=True)
            shell.attach()
            return shell.wait()
        finally:
            box.terminate()


def launch(name, recipe, opts, context, work):
    if opts.local:
        return local(name, context / recipe, opts.check, context, work)
    return remote(name, recipe, opts, context)


def session(problem, theory, opts):
    # Both backends see only the selected problem and shared tools.
    with TemporaryDirectory(prefix="filtration-") as staging:
        context = Path(staging)
        if theory:
            recipe = "Dockerfile"
            files = ("Dockerfile", "lakefile.toml", "lean-toolchain", "verify.sh")
            definition = "Statement.lean"
        else:
            recipe = "environment/Dockerfile"
            files = (recipe, "fetch.py", "tests/Dockerfile", "tests/mps_check.py", "tests/verify.py")
            definition = "problem.toml"
        for filename in files:
            dest = context / filename
            dest.parent.mkdir(exist_ok=True)
            shutil.copy(filename, dest)
        for filename in ("README.md", definition):
            shutil.copy(problem / filename, context)
        tag = "filtration-" + problem.name.lower().replace("_", "-")
        return launch(tag, recipe, opts, context, Path("work") / problem.name)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--local", action="store_true")
    mode.add_argument("--modal", action="store_true")
    parser.add_argument("--cpu", type=int)
    parser.add_argument("--memory", type=lambda s: quantity(s, {"gib": 1024, "gb": 1024, "mib": 1}))
    parser.add_argument("--timeout", type=lambda s: quantity(s, {"h": 3600, "m": 60, "s": 1}))
    theory = Path("problems").is_dir() and Path("lean-toolchain").is_file()
    parser.add_argument("problem", type=Path, help="directory under problems/")
    if theory:
        parser.set_defaults(check=None)
    else:
        parser.add_argument("--check", type=Path, help="check a local solution offline after building the verifier")
    opts = parser.parse_args()
    if opts.local and any(v is not None for v in (opts.cpu, opts.memory, opts.timeout)):
        parser.error("resource flags apply to --modal only")
    if opts.modal and opts.check:
        parser.error("--check requires --local")
    problem = opts.problem
    definition = "Statement.lean" if theory else "problem.toml"
    if (problem.parent != Path("problems")
            or not re.fullmatch(r"[a-zA-Z0-9][a-zA-Z0-9_-]*", problem.name)
            or problem.is_symlink()
            or not all((problem / f).is_file() and not (problem / f).is_symlink()
                       for f in ("README.md", definition))):
        parser.error(f"expected problems/<id> with README.md and {definition}")
    sys.exit(session(problem, theory, opts))
