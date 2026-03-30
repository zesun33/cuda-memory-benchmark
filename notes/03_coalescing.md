# Memory Coalescing

> **Learning Goal**: Understand memory coalescing and its critical impact on GPU performance.

## What is Memory Coalescing?

When threads in a warp (32 threads) access consecutive memory addresses, the GPU can **coalesce** these into a single memory transaction.

## Coalesced vs Non-Coalesced Access

### Coalesced (GOOD ✅)
```
Thread 0 → Address 0
Thread 1 → Address 4
Thread 2 → Address 8
...
Thread 31 → Address 124

Result: 1 transaction of 128 bytes
```

### Strided (BAD ❌)
```
Thread 0 → Address 0
Thread 1 → Address 128  (stride = 32 floats)
Thread 2 → Address 256
...

Result: 32 separate transactions!
```

## Performance Impact

| Access Pattern | Bandwidth Efficiency |
|----------------|---------------------|
| Coalesced (stride 1) | 100% |
| Stride 2 | ~50% |
| Stride 32 | ~3% |
| Random | ~3-5% |

## Code Example

```cpp
// GOOD: Coalesced access
__global__ void coalesced(float* data, int n) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    if (tid < n) {
        data[tid] = data[tid] * 2.0f;  // Consecutive threads, consecutive addresses
    }
}

// BAD: Strided access
__global__ void strided(float* data, int n, int stride) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    int idx = tid * stride;  // Non-consecutive addresses!
    if (idx < n) {
        data[idx] = data[idx] * 2.0f;
    }
}
```

## How Coalescing Works

1. All threads in a warp execute the same instruction simultaneously
2. Hardware combines memory requests to consecutive addresses
3. A 128-byte transaction can serve all 32 threads (4 bytes each)
4. Non-consecutive → multiple transactions → wasted bandwidth

## Rules for Coalescing

1. **Consecutive threads → consecutive addresses**
2. **Start address should be aligned** (128-byte boundary ideal)
3. **Avoid stride patterns** in innermost loop
4. **Use shared memory** for complex access patterns

## TODO: Study Questions

1. [ ] Why does stride-32 access have ~3% efficiency?
2. [ ] How can you fix a strided access pattern?
3. [ ] What is a memory transaction size on modern GPUs?

## TODO: Hands-On Exercise

We will measure the impact of coalescing in:
→ [02_memory_patterns.cu](../src/02_memory_patterns.cu)

## Next Step

→ Proceed to [04_bank_conflicts.md](04_bank_conflicts.md)
