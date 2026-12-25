#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#ifdef _WIN32
#include <windows.h>
static double now(void) {
    LARGE_INTEGER f, t;
    QueryPerformanceFrequency(&f);
    QueryPerformanceCounter(&t);
    return (double)t.QuadPart / (double)f.QuadPart;
}
#else
#include <time.h>
static double now(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + ts.tv_nsec * 1e-9;
}
#endif

static inline uint64_t rdtsc(void) {
    unsigned lo, hi;
    __asm__ volatile("rdtsc" : "=a"(lo), "=d"(hi));
    return ((uint64_t)hi << 32) | lo;
}

#define REP16(s) s; s; s; s; s; s; s; s; s; s; s; s; s; s; s; s

__attribute__((noinline))
static uint64_t lat_imul(uint64_t x, long n) {
    for (long i = 0; i < n; i++) {
        REP16(__asm__ volatile("imul %0, %0" : "+r"(x)));
    }
    return x;
}

__attribute__((noinline))
static uint64_t tp_imul(long n) {
    uint64_t x0 = 1, x1 = 2, x2 = 3, x3 = 4;
    uint64_t x4 = 5, x5 = 6, x6 = 7, x7 = 8;
    for (long i = 0; i < n; i++) {
        __asm__ volatile("imul %0, %0" : "+r"(x0));
        __asm__ volatile("imul %0, %0" : "+r"(x1));
        __asm__ volatile("imul %0, %0" : "+r"(x2));
        __asm__ volatile("imul %0, %0" : "+r"(x3));
        __asm__ volatile("imul %0, %0" : "+r"(x4));
        __asm__ volatile("imul %0, %0" : "+r"(x5));
        __asm__ volatile("imul %0, %0" : "+r"(x6));
        __asm__ volatile("imul %0, %0" : "+r"(x7));
        __asm__ volatile("imul %0, %0" : "+r"(x0));
        __asm__ volatile("imul %0, %0" : "+r"(x1));
        __asm__ volatile("imul %0, %0" : "+r"(x2));
        __asm__ volatile("imul %0, %0" : "+r"(x3));
        __asm__ volatile("imul %0, %0" : "+r"(x4));
        __asm__ volatile("imul %0, %0" : "+r"(x5));
        __asm__ volatile("imul %0, %0" : "+r"(x6));
        __asm__ volatile("imul %0, %0" : "+r"(x7));
    }
    return x0 ^ x1 ^ x2 ^ x3 ^ x4 ^ x5 ^ x6 ^ x7;
}

/* Опорная цепочка: latency of add on x86-64 = 1 cycle.
   По ней переводим тики TSC в такты ядра без perf. */
__attribute__((noinline))
static uint64_t lat_add(uint64_t x, long n) {
    for (long i = 0; i < n; i++) {
        REP16(__asm__ volatile("add %0, %0" : "+r"(x)));
    }
    return x;
}

int main(int argc, char **argv) {
    long n = argc > 1 ? atol(argv[1]) : 10000000;
    int mode = argc > 2 ? atoi(argv[2]) : 0;   /* 1 - lat imul, 2 - tp imul, 3 - lat add */
    uint64_t r = 0;

    if (mode == 3) {
        uint64_t t0 = rdtsc();
        double w0 = now();
        r = lat_add(3, n);
        double w1 = now();
        uint64_t t1 = rdtsc();
        printf("mode=add_lat n=%ld ticks=%llu seconds=%.9f tick_per_instr=%.4f ns_per_instr=%.4f result=%llu\n",
               n, (unsigned long long)(t1 - t0), w1 - w0,
               (double)(t1 - t0) / (16.0 * (double)n), (w1 - w0) * 1e9 / (16.0 * (double)n),
               (unsigned long long)r);
        return 0;
    }

    if (mode == 0 || mode == 1) {
        uint64_t t0 = rdtsc();
        double w0 = now();
        r ^= lat_imul(3, n);
        double w1 = now();
        uint64_t t1 = rdtsc();
        printf("mode=lat n=%ld ticks=%llu seconds=%.9f tick_per_instr=%.4f ns_per_instr=%.4f result=%llu\n",
               n, (unsigned long long)(t1 - t0), w1 - w0,
               (double)(t1 - t0) / (16.0 * (double)n), (w1 - w0) * 1e9 / (16.0 * (double)n),
               (unsigned long long)r);
    }
    if (mode == 0 || mode == 2) {
        uint64_t t0 = rdtsc();
        double w0 = now();
        r ^= tp_imul(n);
        double w1 = now();
        uint64_t t1 = rdtsc();
        printf("mode=tp n=%ld ticks=%llu seconds=%.9f tick_per_instr=%.4f ns_per_instr=%.4f result=%llu\n",
               n, (unsigned long long)(t1 - t0), w1 - w0,
               (double)(t1 - t0) / (16.0 * (double)n), (w1 - w0) * 1e9 / (16.0 * (double)n),
               (unsigned long long)r);
    }
    return 0;
}
