"""Start a research shell from a problem directory."""
import argparse
from pathlib import Path
import shutil
import subprocess
import sys


def quantity(text, units):
    text = text.lower()
    for unit, multiplier in units.items():
        if text.endswith(unit):
            return int(text[:-len(unit)]) * multiplier
    return int(text)


def local(name, dockerfile, candidate):
    if not shutil.which("docker"):
        sys.exit("Install Docker and start its engine before using --local.")
    if candidate:
        if not Path("tests/Dockerfile").exists() or not candidate.is_file():
            sys.exit("--check requires an existing solution in a supported empirical problem.")
        name += "-check"
        dockerfile = "tests/Dockerfile"
        dest = "/answer.sol.gz" if candidate.suffix == ".gz" else "/answer.sol"
        args = ["--network=none", "--read-only", "-v", f"{candidate.resolve()}:{dest}:ro", name, dest]
    else:
        Path("work").mkdir(exist_ok=True)
        args = ["-it", "-v", f"{Path('work').resolve()}:/work", name, "bash"]
    subprocess.run(["docker", "build", "-t", name, "-f", dockerfile, "."], check=True)
    return subprocess.call(["docker", "run", "--rm", *args])


def remote(name, dockerfile, options):
    if sys.version_info < (3, 11):
        sys.exit("Modal mode needs Python 3.11 or newer.")
    import tomllib
    try:
        import modal
    except ImportError:
        sys.exit("Install modal in your Python environment and run python3 -m modal setup.")
    config = Path("problem.toml")
    defaults = tomllib.loads(config.read_text()).get("modal", {}) if config.exists() else {}
    cpu = options.cpu if options.cpu is not None else defaults.get("cpu", 8)
    memory = options.memory if options.memory is not None else defaults.get("memory_mib", 32768)
    seconds = options.timeout if options.timeout is not None else defaults.get("timeout_seconds", 86400)
    if cpu <= 0 or memory <= 0 or not 1 <= seconds <= 86400:
        sys.exit("Choose positive CPU and memory and a timeout of 1s to 24h.")
    print(f"Modal: {cpu} cores, {memory} MiB, {seconds}s. Save files under /work on volume {name}.")
    with modal.enable_output():
        app = modal.App.lookup("filtration", create_if_missing=True)
        image = modal.Image.from_dockerfile(dockerfile, context_dir=".")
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


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--local", action="store_true")
    mode.add_argument("--modal", action="store_true")
    parser.add_argument("--cpu", type=int)
    parser.add_argument("--memory", type=lambda s: quantity(s, {"gib": 1024, "gb": 1024, "mib": 1}))
    parser.add_argument("--timeout", type=lambda s: quantity(s, {"h": 3600, "m": 60, "s": 1}))
    parser.add_argument("--check", type=Path, help="check a local solution offline after building the verifier")
    opts = parser.parse_args()
    tag = "filtration-" + Path.cwd().name
    recipe = "Dockerfile" if Path("Dockerfile").exists() else "environment/Dockerfile"
    if opts.local:
        if any(v is not None for v in (opts.cpu, opts.memory, opts.timeout)):
            parser.error("resource flags apply to --modal only")
        sys.exit(local(tag, recipe, opts.check))
    if opts.check:
        parser.error("--check requires --local")
    sys.exit(remote(tag, recipe, opts))
