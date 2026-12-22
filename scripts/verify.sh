#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
make "ARCH=${CUDA_ARCH:-sm_86}"
./bin/01_global_memory_bw
