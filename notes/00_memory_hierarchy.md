# GPU Memory Hierarchy

> **Learning Goal**: Understand the different levels of GPU memory and their characteristics.

## Overview

Modern GPUs have a complex memory hierarchy designed to balance capacity, bandwidth, and latency:

```
┌─────────────────────────────────────────────────────────────┐
│                      GPU Memory Hierarchy                    │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│   Registers (per thread)                                    │
│   └── Fastest, ~0 cycles latency                           │
│   └── ~255 32-bit registers per thread                     │
│                                                             │
│   Shared Memory / L1 Cache (per SM)                         │
│   └── ~20-30 cycles latency                                │
│   └── 48-164 KB per SM (configurable)                      │
│   └── Programmer-managed scratchpad                        │
│                                                             │
│   L2 Cache (global)                                         │
│   └── ~200 cycles latency                                  │
│   └── 4-50 MB (varies by GPU)                              │
│   └── Hardware-managed                                     │
│                                                             │
│   Global Memory (HBM/GDDR)                                  │
│   └── ~400-600 cycles latency                              │
│   └── 8-80 GB capacity                                     │
│   └── Highest bandwidth (1-3 TB/s for HBM)                 │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

## Memory Types Comparison

| Memory Type | Scope | Lifetime | Latency | Bandwidth | Capacity |
|-------------|-------|----------|---------|-----------|----------|
| Registers | Thread | Thread | ~0 cycles | Highest | ~KB |
| Shared | Block | Block | ~20 cycles | ~10 TB/s | 48-164 KB |
| L1 Cache | SM | Automatic | ~30 cycles | High | 48-128 KB |
| L2 Cache | Device | Automatic | ~200 cycles | Medium | 4-50 MB |
| Global (HBM) | Device | Application | ~400 cycles | ~1-3 TB/s | 8-80 GB |

## TODO: Study Questions

Before moving to the next note, answer these questions:

1. [ ] Why is shared memory faster than global memory?
2. [ ] What is the difference between L1 cache and shared memory?
3. [ ] Why do GPUs have such high global memory bandwidth (TB/s)?
4. [ ] What is HBM and why is it used in AI accelerators?

## TODO: Hands-On Exercise

After reading this note:
1. Run `nvidia-smi` to check your GPU's memory capacity
2. Look up your GPU's theoretical memory bandwidth
3. Calculate: If your GPU has 900 GB/s bandwidth, how long to transfer 1 GB?

## Next Step

→ Proceed to [01_bandwidth_theory.md](01_bandwidth_theory.md)
