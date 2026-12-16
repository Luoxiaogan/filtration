FROM python:3.12-slim-bookworm
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash ca-certificates curl git unzip zstd build-essential \
    && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL https://elan.lean-lang.org/elan-init.sh -o /tmp/elan-init.sh \
    && sh /tmp/elan-init.sh -y --default-toolchain none
ENV PATH="/root/.elan/bin:${PATH}"
WORKDIR /app
COPY lean-toolchain lakefile.toml ./
RUN lake update && lake exe cache get
COPY verify.sh ./
RUN chmod +x verify.sh
COPY Statement.lean README.md ./
RUN lake build Statement
CMD ["bash"]
