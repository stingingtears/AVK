CC ?= gcc
CFLAGS ?= -O2 -g -lm

VERSIONS = v0_orig v1_precision v2_swap v3_row_step v4_alpha v5_restrict v6_stats v7_coeff4

.PHONY: all check stage pair clean

all: $(addprefix results/heat_,$(addsuffix .exe,$(VERSIONS)))

results/heat_%.exe: steps/%.c
	$(CC) -O2 -g $< -o $@ -lm

check: results/heat_v6_stats.exe
	./results/heat_v6_stats.exe --n 512 --steps 100 --out results/v6_512x100.txt
	python src/check.py expected/512x100.txt results/v6_512x100.txt
	./results/heat_v6_stats.exe --n 2048 --steps 200 --out results/v6_2048x200.txt
	python src/check.py expected/2048x200.txt results/v6_2048x200.txt

stage: all
	python scripts/measure.py stage

pair: all
	python scripts/measure.py pair

clean:
	rm -f results/heat_*.exe
