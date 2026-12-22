NVCC ?= nvcc
ARCH ?= sm_86
target := bin/01_global_memory_bw
.PHONY: all benchmark run_global clean
all: $(target)
$(target): src/01_global_memory_bw.cu
	mkdir -p bin
	$(NVCC) -O3 -std=c++17 -arch=$(ARCH) $< -o $@
benchmark run_global: all
	./$(target)
clean:
	$(RM) $(target)
