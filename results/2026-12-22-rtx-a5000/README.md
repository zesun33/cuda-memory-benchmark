# Checked FP32 copy on an RTX A5000

The [480 samples](bandwidth.csv) cover four lengths, two block sizes and four source strides. Writes are contiguous. Five warmups precede 15 timed batches of ten launches each. CUDA events exclude allocation, validation and host transfers. Every output element and a guard region one block long are checked before emitting timings. The L2 cache reported 6,291,456 bytes.

For 4,194,307 values and 256-thread blocks the median logical GB/s for strides 1, 2, 4 and 8 was 591.48, 393.40, 254.02 and 138.55 respectively. The numerator is two times the number of copied values times four bytes. Larger strides spread adjacent threads across more lines. Actual DRAM transactions, cache hits and writebacks were not collected. Small-array rates may include substantial cache reuse.

Build with nvcc targeting sm_86 at -O3, C++17. Source SHA-256 55319304f98bc2de0f33eab24a59a3ab52e9a50cbe28d651680ff3beaaa52b2d. Executable SHA-256 d36f5044c086d0ed3c586030a97c21915cf893d39f81b78af3f16109f89182b9.
