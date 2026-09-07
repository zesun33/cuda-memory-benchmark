# CUDA Memory Benchmark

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
| 1 | [01_global_memory_bw.cu](src/01_global_memory_bw.cu) | Measure global memory bandwidth | 0, 1 | done |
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

```bash
# Build available kernels
make all

# Run the global-memory bandwidth benchmark
./bin/01_global_memory_bw
```

## Expected Results

After completing this project, you should be able to:
- Measure ~80–90% of theoretical peak bandwidth for coalesced access
- See ~10× slower performance for strided access
- Demonstrate bank conflict slowdown in shared memory
- Generate a roofline plot for your GPU

## References

- CUDA C Programming Guide: Memory Hierarchy
- "Roofline: An Insightful Visual Performance Model" — Williams et al.
- NVIDIA GPU Architecture Whitepapers
