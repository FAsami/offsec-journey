# Exploitation lab for Apple Silicon (ARM64).
# Native ARM64 Linux container that can also build and run x86-64 binaries via a
# cross-compiler + qemu-user. gdb attaches to qemu's gdbstub, which is reliable
# where ptrace under emulation is not.
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive \
    QEMU_LD_PREFIX=/usr/x86_64-linux-gnu \
    LANG=C.UTF-8

RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential gdb gdb-multiarch \
        gcc-x86-64-linux-gnu libc6-dev-amd64-cross binutils-x86-64-linux-gnu \
        qemu-user \
        python3 python3-pip python3-venv python3-dev libffi-dev libssl-dev \
        file strace ltrace nasm git curl ca-certificates vim tmux less \
        netcat-openbsd iproute2 procps man-db \
    && rm -rf /var/lib/apt/lists/*

RUN python3 -m venv /opt/venv \
    && /opt/venv/bin/pip install --no-cache-dir pwntools ropgadget
ENV PATH="/opt/venv/bin:${PATH}"

# GEF: a much better gdb view for this work
RUN curl -fsSL -o /root/.gef.py \
        https://raw.githubusercontent.com/hugsy/gef/main/gef.py \
    && echo "source /root/.gef.py" > /root/.gdbinit

WORKDIR /work
CMD ["/bin/bash"]
