"""Download one MIPLIB instance and, when available, one historical vector."""
import gzip
import hashlib
from pathlib import Path
import shutil
import tomllib
from urllib.request import urlopen

config = tomllib.loads(Path("problem.toml").read_text())
for key, filename in [("instance", "model.mps.gz"), ("reference_solution", "reference.sol")]:
    if key not in config:
        continue
    source = config[key]
    digest = hashlib.sha256()
    temporary = Path("download.gz")
    with urlopen(source["url"], timeout=600) as response, temporary.open("wb") as dest:
        for chunk in iter(lambda: response.read(1024 * 1024), b""):
            dest.write(chunk)
            digest.update(chunk)
    actual = digest.hexdigest()
    if source.get("sha256") and actual != source["sha256"]:
        raise ValueError(f"Unexpected SHA-256 for {source['url']}")
    if key == "instance":
        temporary.rename(filename)
        Path("model.sha256").write_text(actual)
    else:
        with gzip.open(temporary, "rb") as src, open(filename, "wb") as dest:
            shutil.copyfileobj(src, dest)
        temporary.unlink()
