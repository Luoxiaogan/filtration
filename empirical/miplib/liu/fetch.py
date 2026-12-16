"""Fetch the original MPS and the published reference point at image build time."""
import gzip
import hashlib
import tomllib
from pathlib import Path
from urllib.request import urlopen

config = tomllib.loads(Path("problem.toml").read_text())
for key, filename in [("instance", "liu.mps.gz"), ("incumbent", "1076.sol")]:
    source = config[key]
    with urlopen(source["url"], timeout=90) as response:
        data = response.read()
    if hashlib.sha256(data).hexdigest() != source["sha256"]:
        raise ValueError(f"Unexpected SHA-256 for {source['url']}")
    Path(filename).write_bytes(gzip.decompress(data) if key == "incumbent" else data)
