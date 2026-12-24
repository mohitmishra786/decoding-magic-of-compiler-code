# Pinned compilers for every listing in the book.
# Build one image per target: docker build --platform linux/amd64 (or arm64).
FROM rust:1.100.1-slim-trixie@sha256:bdf548b9314415469f081d13981d641e7720fb716ca288af2006993cdf8fd819 AS rust
FROM golang:1.26.12-trixie@sha256:b2c8c53becd3d01a624909c470eb30447fd04bbdd6785b24dfc6ec9842f73045 AS go

FROM gcc:16.2.0-trixie@sha256:e2338072078aed0635b9e06de17d9fe2692adbd6d86515523e9f7cb635dc2e34 AS llvm
ARG TARGETARCH
RUN apt-get update -qq && apt-get install -y -qq --no-install-recommends zstd >/dev/null
RUN set -eu; \
    case "$TARGETARCH" in \
      amd64) a=X64;   s=d14d3b1a4aa77813d489e79ea27c9dd8f9d560f6be416ece307dffaf8e3a4c0b ;; \
      arm64) a=ARM64; s=788ba56506544d98bb5a29e59ac1c80055d879faeb5b1c6c74c199a39ad68f38 ;; \
    esac; \
    d="LLVM-23.1.8-Linux-$a"; \
    curl -fsSL --retry 5 -o /tmp/llvm.tar.zst \
      "https://github.com/llvm/llvm-project/releases/download/llvmorg-23.1.8/$d.tar.zst"; \
    echo "$s  /tmp/llvm.tar.zst" | sha256sum -c -; \
    mkdir /llvm; \
    zstd -dc --long=31 /tmp/llvm.tar.zst | tar -x -C /llvm --strip-components=1 --wildcards \
      "$d/bin/clang" "$d/bin/clang++" "$d/bin/clang-23" "$d/bin/opt" "$d/bin/llc" \
      "$d/bin/llvm-mca" "$d/bin/lld" "$d/bin/ld.lld" "$d/bin/llvm-profdata" \
      "$d/bin/llvm-bolt" "$d/bin/mlir-opt" "$d/lib/libbolt_rt*" \
      "$d/lib/clang/23/include/*" "$d/lib/clang/23/lib/*"; \
    rm /tmp/llvm.tar.zst

FROM gcc:16.2.0-trixie@sha256:e2338072078aed0635b9e06de17d9fe2692adbd6d86515523e9f7cb635dc2e34
RUN apt-get update -qq && apt-get install -y -qq --no-install-recommends dwarves python3 valgrind z3 >/dev/null \
    && rm -rf /var/lib/apt/lists/*
COPY --from=llvm /llvm /opt/llvm
COPY --from=rust /usr/local/rustup /usr/local/rustup
COPY --from=rust /usr/local/cargo /usr/local/cargo
COPY --from=go /usr/local/go /usr/local/go
ENV RUSTUP_HOME=/usr/local/rustup CARGO_HOME=/usr/local/cargo GOTOOLCHAIN=local \
    GOFLAGS=-buildvcs=false PYTHONDONTWRITEBYTECODE=1 \
    PATH=/opt/llvm/bin:/usr/local/cargo/bin:/usr/local/go/bin:/usr/local/bin:/usr/bin:/bin
WORKDIR /book
