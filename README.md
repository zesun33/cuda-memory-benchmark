# CUDA Memory Benchmark

<!-- BEGIN GENERATED PROJECT GUIDE -->

## Purpose and first steps

Measure checked CUDA copy bandwidth versus stride.

**Who it is for:** CUDA learners studying memory access and bandwidth.

**First task:** Inspect the recorded sample groups and run the benchmark with a selected GPU.

**What to expect:** 480 raw timings spanning four sizes, four strides and two block sizes.

**Current scope:** The run checks all outputs and a guard region for 32 configurations on an RTX A5000. Rates count logical bytes.

**Start here:** [Bandwidth results](results/2026-12-22-rtx-a5000/README.md).

**Related projects:** [cuda-gemm-optimization](https://github.com/zesun33/cuda-gemm-optimization), [kernel-forge](https://github.com/zesun33/kernel-forge).

[Choose another project](https://github.com/zesun33/personal-projects/blob/main/GETTING_STARTED.md).
<!-- END GENERATED PROJECT GUIDE -->

## Running the experiment

Select a GPU visible to your process and build for its compute capability.

```sh
make ARCH=sm_86
./bin/01_global_memory_bw > bandwidth.csv
```

Read [the hierarchy](notes/00_memory_hierarchy.md) and [bandwidth theory](notes/01_bandwidth_theory.md), predict how stride affects a warp and inspect [the measured results](results/2026-12-22-rtx-a5000/README.md). Compare small working sets with the large odd-sized copy. The guard after the destination tests bounds handling.

[Source](src/01_global_memory_bw.cu) · [Coalescing](notes/03_coalescing.md) · [Roofline model](notes/02_roofline_model.md)
