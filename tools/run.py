"""Start a research shell locally or on Modal."""
import argparse
from contextlib import ExitStack
from pathlib import Path
import re
from tempfile import TemporaryDirectory
import shutil
import subprocess
import sys
import uuid


def quantity(text, units):
    text = text.lower()
    for unit, multiplier in units.items():
        if text.endswith(unit):
            return int(text[:-len(unit)]) * multiplier
    return int(text)


def local(name, dockerfile, options, context, work, theory):
    if not shutil.which("docker"):
        sys.exit("Install Docker and start its engine before using --local.")
    candidate = options.check
    if candidate and (not candidate.is_file() or candidate.is_symlink()):
        sys.exit("--check expects one regular solution file.")

    build = ["docker", "build", "-f", str(dockerfile)]
    if candidate:
        name += "-check"
        if theory:
            build += ["--target", "verification"]
        else:
            build = ["docker", "build", "-f", str(context / "tests/Dockerfile")]
    subprocess.run([*build, "-t", name, str(context)], check=True)

    # A unique name lets us stop this session on timeout without affecting others.
    instance = f"{name}-{uuid.uuid4().hex[:10]}"
    args = ["docker", "run", "--name", instance]
    if not options.keep:
        args.append("--rm")
    cpu = options.cpu or (2 if theory else None)
    memory = options.memory or (5120 if theory else None)
    if cpu:
        args += ["--cpus", str(cpu)]
    if memory:
        args += ["--memory", f"{memory}m", "--memory-swap", f"{memory}m"]
    with ExitStack() as stack:
        source = None
        if candidate:
            args += ["--network=none", "--read-only"]
            if theory:
                # No workspace, prior .olean files, host credentials or Docker socket.
                source = stack.enter_context(candidate.open("rb"))
                args += ["--cap-drop=ALL", "--security-opt=no-new-privileges",
                         "--tmpfs", "/tmp:rw,nosuid,nodev,size=512m", "-i", name]
            else:
                dest = "/answer.sol.gz" if candidate.suffix == ".gz" else "/answer.sol"
                args += ["-v", f"{candidate.resolve()}:{dest}:ro", name, dest]
        else:
            work.mkdir(parents=True, exist_ok=True)
            flags = "-it" if sys.stdin.isatty() and sys.stdout.isatty() else "-i"
            args += [flags, "-v", f"{work.resolve()}:/work", name, "bash"]
        if options.keep:
            print("Keeping container", instance, flush=True)
        try:
            return subprocess.run(args, stdin=source, timeout=options.timeout).returncode
        except (subprocess.TimeoutExpired, KeyboardInterrupt) as error:
            subprocess.run(["docker", "stop", "-t", "5", instance], check=False)
            if isinstance(error, KeyboardInterrupt):
                return 130
            print(f"Session reached {options.timeout}s.", file=sys.stderr)
            return 124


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
        return local(name, context / recipe, opts, context, work, recipe == "Dockerfile")
    return remote(name, recipe, opts, context)


def session(problem, theory, opts):
    # Both backends see only the selected problem and shared tools.
    with TemporaryDirectory(prefix="filtration-") as staging:
        context = Path(staging)
        if theory:
            recipe = "Dockerfile"
            files = ("Dockerfile", "lakefile.toml", "lean-toolchain", "verify.sh", "INSTRUCTIONS.md")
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
    parser.add_argument("--check", type=Path, help="check a local solution or Lean proof in a clean, offline container")
    parser.add_argument("--keep", action="store_true", help="keep the local container after exit")
    opts = parser.parse_args()
    if any(v is not None and v <= 0 for v in (opts.cpu, opts.memory, opts.timeout)):
        parser.error("CPU, memory and timeout must be positive")
    if opts.modal and opts.keep:
        parser.error("--keep requires --local")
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
