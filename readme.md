# CBMC Tutorial

This repository contains example C files and a Dockerfile for running CBMC (C Bounded Model Checker) in a reproducible container.

## Contents

- `workdir/` - Work directory mapped into the docker image
- `dockerfile` - Dockerfile used to build an image with CBMC installed.
- `docker-compose.yml` - optional compose file for running the container.

## Prerequisites

- Docker installed and running on your machine (https://docs.docker.com/get-docker/).
- (Optional) `docker-compose` if you want to use `docker-compose.yml`.

## Build the Docker image

From the `setup` directory (where this README and the `dockerfile` live) run:

```bash
# build a local image named `cbmc-tutorial`
docker compose up --build -d
```

## Run the container (interactive)

To run an interactive shell in the container with the repository mounted so you can run CBMC on the example files:

```bash
docker compose exec cbmc /bin/zsh
```

Inside the container (in the `/workdir`) you can run CBMC commands like:

```bash
# run CBMC on a single file
cbmc file1.c

# run CBMC with unwinding bound 10
cbmc --unwind 10 file1.c

# run CBMC and produce a counterexample trace on failure
cbmc --unwind 20 --trace file1.c
```

## Links and official documentation

- CBMC official site and documentation: https://www.cprover.org/cbmc/
- CBMC docs: https://diffblue.github.io/cbmc/
- CBMC user tutorial: https://www.cprover.org/cprover-manual/cbmc/tutorial/