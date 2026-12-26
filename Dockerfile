ARG RUNNER_VERSION=latest
FROM ghcr.io/actions/actions-runner:${RUNNER_VERSION}

# MBT invokes make and ARM64 npm dependencies compile C and C++ extensions.
USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential \
    && rm -rf /var/lib/apt/lists/*

USER runner
RUN make --version && cc --version && g++ --version && python3 --version
