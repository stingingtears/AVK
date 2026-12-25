CC = gcc
PYTHON ?= python

.PHONY: all run plots clean

all: results/memlat.exe results/bandwidth.exe

results:
	mkdir -p results

results/memlat.exe: src/memlat.c | results
	$(CC) -O2 src/memlat.c -o $@

results/bandwidth.exe: src/bandwidth.c | results
	$(CC) -O3 -march=native src/bandwidth.c -o $@

run: all
	$(PYTHON) scripts/run_memory.py
	$(PYTHON) scripts/plot_memory.py

plots:
	$(PYTHON) scripts/plot_memory.py

clean:
	rm -f results/*.exe
