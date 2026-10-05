# CUDA Memory Benchmark

<!-- BEGIN GENERATED PROJECT GUIDE -->

## Purpose and first steps

Learn CUDA memory behavior through notes and a bandwidth exercise scaffold.

**Who it is for:** CUDA learners studying memory access and bandwidth.

**First task:** Read the memory-hierarchy notes, then implement the TODOs in the global-memory exercise.

**What to expect:** An exercise framework to turn into a correctness-checked bandwidth measurement.

**Current scope:** Notes and an incomplete CUDA exercise are present. Timing, allocation, and copy-kernel TODOs must be completed before it provides a bandwidth result.

**Start here:** [Memory-hierarchy notes](notes/00_memory_hierarchy.md).

**Related projects:** [cuda-gemm-optimization](https://github.com/zesun33/cuda-gemm-optimization), [kernel-forge](https://github.com/zesun33/kernel-forge).

[Choose another project](https://github.com/zesun33/personal-projects/blob/main/GETTING_STARTED.md).
<!-- END GENERATED PROJECT GUIDE -->

GPU memory hierarchy, bandwidth, and optimization techniques.

## Goals

This repo covers:
- GPU memory hierarchy (Registers → Shared → L1 → L2 → Global/HBM)
- Memory bandwidth theory and measurement
- Memory access patterns and their performance impact
- Roofline model for performance analysis
- Bank conflicts and how to avoid them

## Learning Roadmap

### Phase 1: Theory (Notes)

| # | Note | Topic | Status |
|---|------|-------|--------|
| 0 | [00_memory_hierarchy.md](notes/00_memory_hierarchy.md) | GPU memory architecture overview | done |
| 1 | [01_bandwidth_theory.md](notes/01_bandwidth_theory.md) | Theoretical vs achieved bandwidth | done |
| 2 | [02_roofline_model.md](notes/02_roofline_model.md) | Roofline analysis methodology | done |
| 3 | [03_coalescing.md](notes/03_coalescing.md) | Memory coalescing patterns | done |
| 4 | [04_bank_conflicts.md](notes/04_bank_conflicts.md) | Shared memory bank conflicts | done |

### Phase 2: Implementation (Code)

| # | File | Concept | Prereq Notes | Status |
|---|------|---------|--------------|--------|
| 1 | [01_global_memory_bw.cu](src/01_global_memory_bw.cu) | Measure global memory bandwidth | 0, 1 | exercise |
| 2 | `src/02_memory_patterns.cu` | Sequential vs strided vs random | 1, 3 | planned |
| 3 | `src/03_shared_memory_bw.cu` | Shared memory latency/bandwidth | 0, 4 | planned |
| 4 | `src/04_bank_conflicts.cu` | Demonstrate bank conflict impact | 4 | planned |
| 5 | `src/05_cache_analysis.cu` | L1/L2 cache behavior | 0 | planned |

### Phase 3: Analysis

| # | File | Purpose | Status |
|---|------|---------|--------|
| 1 | `analysis/roofline_plot.py` | Generate roofline model plot | planned |
| 2 | `analysis/bandwidth_results.py` | Visualize benchmark results | planned |

## Build & Run

The current CUDA file is an exercise scaffold. The copy kernel, allocation, timing, and result checks contain TODOs. It builds a program that prints exercise guidance; complete and correctness-check these sections before reporting bandwidth. Choose your GPU architecture with `make ARCH=sm_XX`.

```bash
# Build available kernels
make all

# Run the global-memory bandwidth benchmark
./bin/01_global_memory_bw
```

## Learning outcomes after implementation

After completing this project, you should be able to:
- Measure bandwidth for a checked coalesced copy on your own GPU
- Compare checked coalesced and strided access with recorded inputs and timings
- Demonstrate bank conflict slowdown in shared memory
- Generate a roofline plot for your GPU

## References

- CUDA C Programming Guide: Memory Hierarchy
- "Roofline: An Insightful Visual Performance Model" — Williams et al.
- NVIDIA GPU Architecture Whitepapers
