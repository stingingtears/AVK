CC ?= gcc
BASE = -O2 -fno-tree-vectorize
BRANCHY = $(BASE) -fno-if-conversion -fno-if-conversion2

.PHONY: all run clean results

all: results/part_a_branchy.exe results/part_a.exe \
     results/part_b_branchy.exe results/part_b.exe results/part_c.exe \
     results/part_d.exe results/part_e.exe results/part_e_align1.exe \
     results/part_e_align64.exe

results:
	mkdir -p results

results/part_a_branchy.exe: src/part_a.c | results
	$(CC) $(BRANCHY) $< -o $@

results/part_a.exe: src/part_a.c | results
	$(CC) $(BASE) $< -o $@

results/part_b_branchy.exe: src/part_b.c | results
	$(CC) $(BRANCHY) $< -o $@

results/part_b.exe: src/part_b.c | results
	$(CC) $(BASE) $< -o $@

results/part_c.exe: src/part_c.c | results
	$(CC) $(BASE) $< -o $@

results/part_d.exe: src/part_d.c | results
	$(CC) $(BASE) $< -o $@

results/part_e.exe: src/part_e.c | results
	$(CC) -O2 -fno-inline -falign-functions=16 $< -o $@

results/part_e_align1.exe: src/part_e.c | results
	$(CC) -O2 -fno-inline -falign-functions=1 $< -o $@

results/part_e_align64.exe: src/part_e.c | results
	$(CC) -O2 -fno-inline -falign-functions=64 $< -o $@

run: all
	python scripts/run.py
	python scripts/plot.py

clean:
	rm -f results/*.exe
