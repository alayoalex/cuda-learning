FROM nvidia/cuda:12.9.1-devel-ubuntu24.04

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential gdb cmake git valgrind \
&& rm -rf /var/lib/apt/lists/*
