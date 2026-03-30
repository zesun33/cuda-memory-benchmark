# Makefile for CUDA Memory Benchmark

NVCC = nvcc
NVCC_FLAGS = -O3 -std=c++17
ARCH ?= sm_86  # Change to your GPU architecture

# Directories
SRC_DIR = src
BUILD_DIR = build
BIN_DIR = bin

# Create directories
$(shell mkdir -p $(BUILD_DIR) $(BIN_DIR))

# Source files
SOURCES = $(wildcard $(SRC_DIR)/*.cu)
BINARIES = $(patsubst $(SRC_DIR)/%.cu,$(BIN_DIR)/%,$(SOURCES))

# Default target
all: $(BINARIES)

# Pattern rule for CUDA files
$(BIN_DIR)/%: $(SRC_DIR)/%.cu
	$(NVCC) $(NVCC_FLAGS) -arch=$(ARCH) $< -o $@

# Run all benchmarks
benchmark: all
	@echo "=== Global Memory Bandwidth ===" && ./$(BIN_DIR)/01_global_memory_bw || true
	@echo ""
	@echo "=== Memory Patterns ===" && ./$(BIN_DIR)/02_memory_patterns || true
	@echo ""
	@echo "=== Shared Memory Bandwidth ===" && ./$(BIN_DIR)/03_shared_memory_bw || true
	@echo ""
	@echo "=== Bank Conflicts ===" && ./$(BIN_DIR)/04_bank_conflicts || true
	@echo ""
	@echo "=== Cache Analysis ===" && ./$(BIN_DIR)/05_cache_analysis || true

# Individual targets
run_global: $(BIN_DIR)/01_global_memory_bw
	./$(BIN_DIR)/01_global_memory_bw

run_patterns: $(BIN_DIR)/02_memory_patterns
	./$(BIN_DIR)/02_memory_patterns

run_shared: $(BIN_DIR)/03_shared_memory_bw
	./$(BIN_DIR)/03_shared_memory_bw

run_bank: $(BIN_DIR)/04_bank_conflicts
	./$(BIN_DIR)/04_bank_conflicts

run_cache: $(BIN_DIR)/05_cache_analysis
	./$(BIN_DIR)/05_cache_analysis

# Clean
clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)

.PHONY: all benchmark clean run_global run_patterns run_shared run_bank run_cache
