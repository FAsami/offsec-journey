#!/usr/bin/env bash
# Build (first time) and enter the exploitation lab.
# Your whole learning directory is mounted at /work inside the container.
set -euo pipefail

IMAGE="pwnlab"
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../.." && pwd)"

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
    echo "[*] Building $IMAGE (first run only, a few minutes)..."
    docker build -t "$IMAGE" "$HERE"
fi

exec docker run --rm -it \
    --hostname pwnlab \
    --cap-add=SYS_PTRACE --security-opt seccomp=unconfined \
    -v "$ROOT":/work \
    "$IMAGE" "$@"
