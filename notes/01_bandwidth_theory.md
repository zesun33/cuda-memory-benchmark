# Memory Bandwidth Theory

> **Learning Goal**: Understand theoretical vs achieved bandwidth and how to calculate it.

## What is Memory Bandwidth?

Memory bandwidth is the rate at which data can be read from or written to memory.

**Formula:**
```
Bandwidth (GB/s) = Data Transferred (GB) / Time (seconds)
```

## Theoretical Peak Bandwidth

Calculated from hardware specifications:

```
Theoretical BW = Memory Clock × Bus Width × Transfers per Clock / 8
```

**Example (RTX 4090):**
- Memory Clock: 1313 MHz (effective 21 Gbps with GDDR6X)
- Bus Width: 384 bits
- Theoretical BW = 21 × 384 / 8 = 1008 GB/s

## Achieved Bandwidth

Real-world bandwidth is always lower due to:
1. **Memory access patterns** (coalesced vs strided)
2. **Bank conflicts** in shared memory
3. **Cache effects** (hits reduce global memory traffic)
4. **Kernel overhead** (launch latency, synchronization)

**Efficiency:**
```
Efficiency (%) = Achieved BW / Theoretical BW × 100
```

Good CUDA kernels achieve **80-90%** of theoretical peak for memory-bound operations.

## Measuring Bandwidth in CUDA

```cpp
// Pseudocode for bandwidth measurement
float elapsed_time_ms;
cudaEvent_t start, stop;
cudaEventCreate(&start);
cudaEventCreate(&stop);

cudaEventRecord(start);
// Your kernel or memory operation
kernel<<<grid, block>>>(...);
cudaEventRecord(stop);

cudaEventSynchronize(stop);
cudaEventElapsedTime(&elapsed_time_ms, start, stop);

float bandwidth_GBps = (bytes_transferred / 1e9) / (elapsed_time_ms / 1000);
```

## TODO: Study Questions

1. [ ] What is the theoretical bandwidth of YOUR GPU?
2. [ ] Why is achieved bandwidth always less than theoretical?
3. [ ] What bandwidth efficiency would you expect from a naive memory copy?

## TODO: Hands-On Exercise

After reading this note:
1. Look up your GPU's memory specifications
2. Calculate its theoretical bandwidth
3. We'll measure achieved bandwidth in `01_global_memory_bw.cu`

## Key Formulas to Remember

| Metric | Formula |
|--------|---------|
| Bandwidth | Data / Time |
| Theoretical BW | Clock × Width × Transfers / 8 |
| Efficiency | Achieved / Theoretical × 100% |
| Operational Intensity | FLOPs / Bytes Transferred |

## Next Step

→ Proceed to [02_roofline_model.md](02_roofline_model.md)
