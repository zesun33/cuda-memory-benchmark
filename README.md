# CUDA Memory Benchmark

A learning-focused project to understand GPU memory hierarchy, bandwidth, and optimization techniques.

## 🎯 Learning Goals

By completing this project, you will understand:
- GPU memory hierarchy (Registers → Shared → L1 → L2 → Global/HBM)
- Memory bandwidth theory and measurement
- Memory access patterns and their performance impact
- Roofline model for performance analysis
- Bank conflicts and how to avoid them

## 📚 Learning Roadmap

### Phase 1: Theory (Notes)
Complete these notes before writing any code:

| # | Note | Topic | Status |
|---|------|-------|--------|
| 0 | [00_memory_hierarchy.md](notes/00_memory_hierarchy.md) | GPU memory architecture overview | ⬜ |
| 1 | [01_bandwidth_theory.md](notes/01_bandwidth_theory.md) | Theoretical vs achieved bandwidth | ⬜ |
| 2 | [02_roofline_model.md](notes/02_roofline_model.md) | Roofline analysis methodology | ⬜ |
| 3 | [03_coalescing.md](notes/03_coalescing.md) | Memory coalescing patterns | ⬜ |
| 4 | [04_bank_conflicts.md](notes/04_bank_conflicts.md) | Shared memory bank conflicts | ⬜ |

### Phase 2: Implementation (Code)
Build each kernel incrementally:

| # | File | Concept | Prereq Notes | Status |
|---|------|---------|--------------|--------|
| 1 | [01_global_memory_bw.cu](src/01_global_memory_bw.cu) | Measure global memory bandwidth | 0, 1 | ⬜ |
| 2 | [02_memory_patterns.cu](src/02_memory_patterns.cu) | Sequential vs strided vs random | 1, 3 | ⬜ |
| 3 | [03_shared_memory_bw.cu](src/03_shared_memory_bw.cu) | Shared memory latency/bandwidth | 0, 4 | ⬜ |
| 4 | [04_bank_conflicts.cu](src/04_bank_conflicts.cu) | Demonstrate bank conflict impact | 4 | ⬜ |
| 5 | [05_cache_analysis.cu](src/05_cache_analysis.cu) | L1/L2 cache behavior | 0 | ⬜ |

### Phase 3: Analysis
| # | File | Purpose | Status |
|---|------|---------|--------|
| 1 | [roofline_plot.py](analysis/roofline_plot.py) | Generate roofline model plot | ⬜ |
| 2 | [bandwidth_results.py](analysis/bandwidth_results.py) | Visualize benchmark results | ⬜ |

## 🔧 Build & Run

```bash
# Build all kernels
make all

# Run specific benchmark
./bin/01_global_memory_bw

# Run all benchmarks
make benchmark
```

## 📊 Expected Results

After completing this project, you should be able to:
- Measure ~80-90% of theoretical peak bandwidth for coalesced access
- See ~10x slower performance for strided access
- Demonstrate bank conflict slowdown in shared memory
- Generate a roofline plot for your GPU

## 🔗 Relevance

**Micron Interview**: This project demonstrates understanding of memory systems and their impact on ML workloads - exactly what Dave Roberts (Principal System Architect) will ask about.

## 📖 References

- CUDA C Programming Guide: Memory Hierarchy
- "Roofline: An Insightful Visual Performance Model" - Williams et al.
- NVIDIA GPU Architecture Whitepapers
