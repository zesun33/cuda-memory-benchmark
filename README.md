# CUDA Memory Benchmark

<!-- BEGIN GENERATED PROJECT GUIDE -->

## CUDA memory bandwidth

Measure how source stride affects GPU copy bandwidth with contiguous writes.

The benchmark checks the output and a guard region before recording 480 timings across 32 configurations.

On an RTX A5000, increasing stride from 1 to 8 reduced median logical bandwidth from 591.48 to 138.55 GB/s for 4,194,307 values and 256-thread blocks.

[Bandwidth measurements and raw data](results/2026-12-22-rtx-a5000/README.md)

Compare the 256-thread runs at a fixed length of 4,194,307 values.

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
