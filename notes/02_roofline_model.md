# Roofline Model

> **Learning Goal**: Understand how to use the roofline model to analyze GPU kernel performance.

## What is the Roofline Model?

The roofline model is a visual performance model that helps identify whether a kernel is:
- **Compute-bound**: Limited by computational throughput (FLOPS)
- **Memory-bound**: Limited by memory bandwidth

## The Key Formula

```
Attainable Performance = min(Peak FLOPS, Peak Bandwidth × Operational Intensity)
```

Where:
- **Peak FLOPS**: Maximum compute capability (e.g., 82 TFLOPS for RTX 4090)
- **Peak Bandwidth**: Maximum memory bandwidth (e.g., 1008 GB/s)
- **Operational Intensity**: FLOPs per byte transferred (FLOPs/Byte)

## The Roofline Plot

```
Performance (GFLOPS)
        │
  Peak ─┼───────────────────────────── Compute Ceiling
        │                    ╱
        │                  ╱
        │                ╱
        │              ╱
        │            ╱  ← Memory Bandwidth Ceiling
        │          ╱
        │        ╱
        │      ╱
        │    ╱
        │  ╱
        │╱
        └───────────────────────────────
            Operational Intensity (FLOPs/Byte)
```

## Ridge Point

The **ridge point** is where the two ceilings meet:

```
Ridge Point OI = Peak FLOPS / Peak Bandwidth
```

**Example (RTX 4090):**
```
Ridge Point = 82 TFLOPS / 1008 GB/s = 81.3 FLOPs/Byte
```

- OI < 81.3: Memory-bound
- OI > 81.3: Compute-bound

## Common ML Operations

| Operation | Typical OI | Bound |
|-----------|-----------|-------|
| Memory Copy | 0 | Memory |
| Element-wise (ReLU) | 0.25-1 | Memory |
| Batch Norm | 1-4 | Memory |
| Convolution | 10-100+ | Depends on size |
| GEMM (large) | 50-200+ | Compute |

## TODO: Study Questions

1. [ ] What is the ridge point for YOUR GPU?
2. [ ] Is a simple vector addition compute-bound or memory-bound? Why?
3. [ ] How can you increase operational intensity?
4. [ ] Why is GEMM often compute-bound for large matrices?

## TODO: Hands-On Exercise

Calculate the operational intensity for:
1. Vector addition: `C[i] = A[i] + B[i]`
   - FLOPs: 1 per element
   - Bytes: 12 per element (read A, B, write C as float32)
   - OI = 1/12 = 0.083 → Very memory-bound!

2. Matrix multiply: `C[M,N] = A[M,K] × B[K,N]`
   - FLOPs: 2×M×N×K
   - Bytes: 4×(M×K + K×N + M×N)
   - OI increases with matrix size!

## Next Step

→ Proceed to [03_coalescing.md](03_coalescing.md)
