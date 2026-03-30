# Shared Memory Bank Conflicts

> **Learning Goal**: Understand shared memory banks and how to avoid conflicts.

## What is Shared Memory?

Shared memory is a fast, programmer-managed scratchpad memory:
- Located on-chip (inside the SM)
- ~20-30 cycle latency (vs ~400 for global memory)
- Shared among threads in same block
- Limited size: 48-164 KB per SM

## Bank Organization

Shared memory is divided into **32 banks** (for 32 threads per warp):

```
Bank 0:  Address 0, 128, 256, ...
Bank 1:  Address 4, 132, 260, ...
Bank 2:  Address 8, 136, 264, ...
...
Bank 31: Address 124, 252, 380, ...
```

**Rule**: Consecutive 4-byte words map to consecutive banks.

## Bank Conflicts

A **bank conflict** occurs when multiple threads in a warp access different addresses in the **same bank**:

### No Conflict (GOOD ✅)
```
Thread 0  → Bank 0
Thread 1  → Bank 1
Thread 2  → Bank 2
...
Thread 31 → Bank 31

Result: All 32 accesses in parallel!
```

### 2-way Conflict (BAD ❌)
```
Thread 0  → Bank 0
Thread 1  → Bank 2
Thread 2  → Bank 0   ← Same bank as Thread 0!
...

Result: Serialized into 2 transactions
```

### 32-way Conflict (WORST ❌❌)
```
All threads → Bank 0  (e.g., column access in row-major array)

Result: 32 serial transactions = 32x slower!
```

## Common Conflict Patterns

| Access Pattern | Conflict Level |
|----------------|----------------|
| Linear (stride 1) | None |
| Stride 2 | 2-way |
| Stride 32 | 32-way (worst!) |
| Random | Variable |

## Code Example

```cpp
__shared__ float smem[32][32];

// NO CONFLICT: Row access
float val = smem[threadIdx.y][threadIdx.x];  // ✅

// 32-WAY CONFLICT: Column access
float val = smem[threadIdx.x][threadIdx.y];  // ❌ All access same bank!

// FIX: Pad the array
__shared__ float smem_padded[32][33];  // +1 padding
float val = smem_padded[threadIdx.x][threadIdx.y];  // ✅ No conflict!
```

## Padding Technique

Add an extra column to break the stride-32 pattern:

```cpp
// Before: smem[32][32] - column access has 32-way conflict
// After:  smem[32][33] - column access has no conflict

// Why it works:
// Bank 0: col 0, row 0 → addresses 0, 132, 264...
// Bank 1: col 0, row 1 → addresses 33, 165, 297...
// Different banks!
```

## TODO: Study Questions

1. [ ] How many banks does shared memory have?
2. [ ] What causes a bank conflict?
3. [ ] How does the padding technique work?
4. [ ] When is a 32-way conflict acceptable? (Hint: broadcast)

## TODO: Hands-On Exercise

We will measure bank conflict impact in:
→ [04_bank_conflicts.cu](../src/04_bank_conflicts.cu)

## Summary

| To Avoid | Do This |
|----------|---------|
| Bank conflicts | Use stride-1 or pad arrays |
| 32-way conflicts | Always pad 2D arrays [N][N+1] |
| Column access conflicts | Transpose data or use padding |
