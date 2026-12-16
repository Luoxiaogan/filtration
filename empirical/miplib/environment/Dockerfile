FROM python:3.12-slim-bookworm

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    ca-certificates \
    build-essential \
    curl \
    git \
    coinor-cbc \
    glpk-utils \
  && rm -rf /var/lib/apt/lists/*

# License-free solvers only. Gurobi, CPLEX, COPT and the other commercial solvers named in
# the MIPLIB record are deliberately absent.
RUN pip install --no-cache-dir \
    numpy==2.4.6 \
    scipy==1.17.1 \
    networkx==3.6.1 \
    highspy==1.12.0 \
    pyscipopt==6.2.1 \
    ortools==9.15.6755 \
    pulp==3.3.2

WORKDIR /app
COPY problem.toml fetch.py README.md ./
RUN python fetch.py
COPY tests/mps_check.py tests/verify.py ./
RUN chmod +x verify.py && ln -s /app/verify.py /usr/local/bin/verify
WORKDIR /work
CMD ["bash"]
