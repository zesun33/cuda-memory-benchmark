// Effective bandwidth counts one logical read and one logical write per element.
#include <cuda_runtime.h>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <vector>

#define CUDA(op) do { cudaError_t e = (op); if (e != cudaSuccess) { \
    std::fprintf(stderr, "%s: %s\n", #op, cudaGetErrorString(e)); std::exit(1); } } while (0)

__global__ void copy_kernel(float *dst, const float *src, size_t n, unsigned stride) {
    const size_t i = size_t(blockIdx.x) * blockDim.x + threadIdx.x;
    if (i < n) dst[i] = src[i * stride];
}

static void run(size_t n, unsigned block, unsigned stride) {
    const unsigned grid = (n + block - 1) / block;
    const size_t count = n * stride;
    std::vector<float> input(count), output(n + block);
    for (size_t i = 0; i < count; ++i) input[i] = float((i * 16777619u) % 16777213u);
    float *src, *dst;
    CUDA(cudaMalloc(&src, count * sizeof(float)));
    CUDA(cudaMalloc(&dst, output.size() * sizeof(float)));
    CUDA(cudaMemcpy(src, input.data(), count * sizeof(float), cudaMemcpyHostToDevice));
    CUDA(cudaMemset(dst, 0xff, output.size() * sizeof(float)));
    for (int i=0; i<5; ++i) copy_kernel<<<grid,block>>>(dst,src,n,stride);
    CUDA(cudaGetLastError());
    cudaEvent_t start, stop;
    CUDA(cudaEventCreate(&start));
    CUDA(cudaEventCreate(&stop));
    std::vector<float> times(15);
    for (auto &ms : times) {
        CUDA(cudaEventRecord(start));
        for (int i=0; i<10; ++i) copy_kernel<<<grid,block>>>(dst,src,n,stride);
        CUDA(cudaGetLastError());
        CUDA(cudaEventRecord(stop));
        CUDA(cudaEventSynchronize(stop));
        CUDA(cudaEventElapsedTime(&ms,start,stop));
        ms /= 10;
        if (!(ms > 0 && std::isfinite(ms))) std::exit(2);
    }
    CUDA(cudaMemcpy(output.data(), dst, output.size()*sizeof(float), cudaMemcpyDeviceToHost));
    for (size_t i=0; i<output.size(); ++i) {
        if (i<n ? output[i] != input[i*stride] : !std::isnan(output[i])) {
            std::fprintf(stderr,"Mismatch or guard overwritten at %zu\n",i);
            std::exit(3);
        }
    }
    int sample=0;
    for (float ms : times)
        std::printf("%zu,%u,%u,%d,%.9g,%.6f\n",n,block,stride,++sample,ms,2.0*n*sizeof(float)/ms/1e6);
    CUDA(cudaEventDestroy(start));
    CUDA(cudaEventDestroy(stop));
    CUDA(cudaFree(src));
    CUDA(cudaFree(dst));
}

int main() {
    CUDA(cudaSetDevice(0));
    cudaDeviceProp prop;
    CUDA(cudaGetDeviceProperties(&prop,0));
    std::fprintf(stderr,"%s visible device 0, L2 %d bytes\n",prop.name,prop.l2CacheSize);
    std::puts("elements,threads,read_stride,sample,ms,logical_GB_s");
    for (size_t n : {1u,257u,32771u,4194307u})
        for (unsigned stride : {1u,2u,4u,8u})
            for (unsigned block : {128u,256u}) run(n,block,stride);
}
