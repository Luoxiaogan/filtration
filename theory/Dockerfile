FROM python:3.12-slim-bookworm AS toolchain
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash ca-certificates curl git unzip zstd build-essential \
    && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL https://elan.lean-lang.org/elan-init.sh -o /tmp/elan-init.sh \
    && sh /tmp/elan-init.sh -y --default-toolchain none
ENV PATH="/root/.elan/bin:${PATH}"
WORKDIR /app
COPY lean-toolchain lakefile.toml ./
RUN lake update && lake exe cache get

FROM toolchain AS statement
COPY verify.sh ./
RUN chmod +x verify.sh
COPY Statement.lean README.md ./
RUN lake build Statement

# A new container from this stage receives just the submitted source.
FROM statement AS verification
ENTRYPOINT ["/app/verify.sh", "-"]

# Keep the research tools in the default (last) stage for Docker and Modal.
FROM toolchain AS research
RUN apt-get update && apt-get install -y --no-install-recommends \
    wget poppler-utils ripgrep && rm -rf /var/lib/apt/lists/* \
    && python -m pip install --no-cache-dir uv
COPY --from=statement /app/.lake/build/ ./.lake/build/
COPY --from=statement /app/Statement.lean /app/README.md /app/verify.sh ./
COPY INSTRUCTIONS.md ./
CMD ["bash"]
