FROM python:3.12-slim-bookworm
WORKDIR /app
COPY problem.toml fetch.py README.md ./
RUN python fetch.py
COPY tests/mps_check.py tests/verify.py ./
ENTRYPOINT ["python", "-B", "/app/verify.py"]
