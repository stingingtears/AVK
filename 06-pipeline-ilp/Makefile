CC ?= gcc

.PHONY: all run clean

all: results/asm_bench.exe results/ilp_small.exe results/ilp_large.exe

results:
	mkdir -p results

results/asm_bench.exe: src/asm_bench.c | results
	$(CC) -O2 $< -o $@

results/ilp_small.exe: src/ilp.c | results
	$(CC) -O2 -fno-tree-vectorize -DN=8192 $< -lm -o $@

results/ilp_large.exe: src/ilp.c | results
	$(CC) -O2 -fno-tree-vectorize -DN=1000000 $< -lm -o $@

run: all
	python scripts/run.py

clean:
	rm -f results/*.exe
