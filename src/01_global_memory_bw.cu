/*
 * 01_global_memory_bw.cu - Global Memory Bandwidth Benchmark
 * 
 * LEARNING GOAL: Measure and understand GPU global memory bandwidth.
 * 
 * PREREQUISITES:
 * - Read notes/00_memory_hierarchy.md
 * - Read notes/01_bandwidth_theory.md
 * 
 * TODO: Implement this kernel step by step following the instructions below.
 */

#include <cuda_runtime.h>
#include <stdio.h>
#include <stdlib.h>

// ============================================================================
// STEP 1: Understand the Goal
// ============================================================================
// We want to measure the maximum achievable memory bandwidth by performing
// a simple operation: copying data from one array to another.
// 
// Bandwidth = (Read + Write bytes) / Time
//           = (2 * N * sizeof(float)) / Time
//
// A good implementation should achieve ~80-90% of theoretical peak.
// ============================================================================

// ============================================================================
// STEP 2: Implement the Kernel
// ============================================================================
// TODO: Complete this kernel
// Each thread should copy one element from 'src' to 'dst'
// Make sure threads access consecutive addresses (coalesced access)

__global__ void copy_kernel(float* dst, const float* src, size_t n) {
    // TODO: Calculate global thread index
    // size_t idx = ???
    
    // TODO: Bounds check and copy
    // if (idx < n) {
    //     dst[idx] = src[idx];
    // }
    
    // YOUR CODE HERE
}

// ============================================================================
// STEP 3: Implement with Different Block Sizes
// ============================================================================
// TODO: Does block size affect bandwidth? Try different values.

void run_bandwidth_test(size_t n, int block_size) {
    // TODO: Allocate device memory
    // float *d_src, *d_dst;
    // cudaMalloc(&d_src, n * sizeof(float));
    // cudaMalloc(&d_dst, n * sizeof(float));
    
    // TODO: Initialize source array on device
    // (Hint: use cudaMemset or a simple init kernel)
    
    // TODO: Calculate grid size
    // int grid_size = (n + block_size - 1) / block_size;
    
    // TODO: Create CUDA events for timing
    // cudaEvent_t start, stop;
    // cudaEventCreate(&start);
    // cudaEventCreate(&stop);
    
    // TODO: Warmup run (important for accurate timing!)
    
    // TODO: Timed run
    // cudaEventRecord(start);
    // copy_kernel<<<grid_size, block_size>>>(d_dst, d_src, n);
    // cudaEventRecord(stop);
    // cudaEventSynchronize(stop);
    
    // TODO: Calculate and print bandwidth
    // float ms;
    // cudaEventElapsedTime(&ms, start, stop);
    // float bytes = 2.0f * n * sizeof(float);  // Read + Write
    // float bandwidth_GBps = (bytes / 1e9) / (ms / 1000);
    // printf("Block size: %d, Bandwidth: %.2f GB/s\n", block_size, bandwidth_GBps);
    
    // TODO: Cleanup
    // cudaFree(d_src);
    // cudaFree(d_dst);
    // cudaEventDestroy(start);
    // cudaEventDestroy(stop);
    
    printf("TODO: Implement this function!\n");
}

// ============================================================================
// STEP 4: Main Function
// ============================================================================

int main(int argc, char** argv) {
    printf("=============================================================\n");
    printf("Global Memory Bandwidth Benchmark\n");
    printf("=============================================================\n");
    
    // Default size: 256 MB of floats
    size_t n = 64 * 1024 * 1024;  // 64M floats = 256 MB
    
    if (argc > 1) {
        n = atoi(argv[1]) * 1024 * 1024;
    }
    
    printf("Array size: %zu floats (%.2f MB)\n", n, n * sizeof(float) / 1e6);
    printf("\n");
    
    // TODO: Query GPU properties
    // cudaDeviceProp prop;
    // cudaGetDeviceProperties(&prop, 0);
    // printf("GPU: %s\n", prop.name);
    // printf("Theoretical bandwidth: %.2f GB/s\n", 
    //        2.0 * prop.memoryClockRate * (prop.memoryBusWidth / 8) / 1e6);
    
    // TODO: Test different block sizes
    printf("\nTesting different block sizes:\n");
    int block_sizes[] = {32, 64, 128, 256, 512, 1024};
    for (int i = 0; i < 6; i++) {
        run_bandwidth_test(n, block_sizes[i]);
    }
    
    return 0;
}

// ============================================================================
// EXPECTED RESULTS (approximate)
// ============================================================================
// On RTX 4090 (theoretical ~1008 GB/s):
//   - Block 32:  ~600-700 GB/s (suboptimal)
//   - Block 128: ~850-900 GB/s (good)
//   - Block 256: ~850-900 GB/s (good)
//   - Block 512: ~850-900 GB/s (good)
//
// Questions to consider:
// 1. Why does block size 32 have lower bandwidth?
// 2. Why don't we reach 100% of theoretical?
// 3. What if we use strided access instead of coalesced?
// ============================================================================
