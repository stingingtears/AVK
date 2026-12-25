#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#ifdef _WIN32
#include <windows.h>
static double now(void) {
    LARGE_INTEGER f, t;
    QueryPerformanceFrequency(&f);
    QueryPerformanceCounter(&t);
    return (double)t.QuadPart / (double)f.QuadPart;
}
static void pin_cpu(void) {
    SYSTEM_INFO si;
    GetSystemInfo(&si);
    DWORD idx = si.dwNumberOfProcessors > 4 ? 4 : 0;
    SetProcessAffinityMask(GetCurrentProcess(), (DWORD_PTR)1 << idx);
}
#else
static double now(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + ts.tv_nsec * 1e-9;
}
static void pin_cpu(void) {}
#endif

__attribute__((noinline))
static uint64_t read_words(const uint64_t *p, size_t n) {
    uint64_t s0 = 0, s1 = 0, s2 = 0, s3 = 0;
    uint64_t s4 = 0, s5 = 0, s6 = 0, s7 = 0;
    size_t i = 0;
    for (; i + 7 < n; i += 8) {
        s0 += p[i];     s1 += p[i + 1]; s2 += p[i + 2]; s3 += p[i + 3];
        s4 += p[i + 4]; s5 += p[i + 5]; s6 += p[i + 6]; s7 += p[i + 7];
    }
    for (; i < n; i++) s0 += p[i];
    return s0 ^ s1 ^ s2 ^ s3 ^ s4 ^ s5 ^ s6 ^ s7;
}

__attribute__((noinline))
static void write_words(uint64_t *p, size_t n) {
    for (size_t i = 0; i < n; i++) p[i] = (uint64_t)i;
}

int main(int argc, char **argv) {
    pin_cpu();
    size_t bytes = argc > 1 ? (size_t)strtoull(argv[1], NULL, 0)
                            : (size_t)256 << 20;
    bytes -= bytes % sizeof(uint64_t);
    if (!bytes) return 1;
    size_t n = bytes / sizeof(uint64_t);
    uint64_t *a = malloc(bytes);
    if (!a) return 1;
    for (size_t i = 0; i < n; i++) a[i] = (uint64_t)i;

    size_t passes = ((size_t)64 << 20) / bytes;
    if (!passes) passes = 1;
    volatile uint64_t sink = 0;
    double best_r = 1e30, best_w = 1e30;

    for (int r = 0; r < 5; r++) {
        uint64_t acc = 0;
        double t0 = now();
        for (size_t k = 0; k < passes; k++) {
            acc ^= read_words(a, n);
            __asm__ volatile("" ::: "memory");
        }
        double t = now() - t0;
        if (t < best_r) best_r = t;
        sink ^= acc;
    }

    for (int r = 0; r < 5; r++) {
        double t0 = now();
        for (size_t k = 0; k < passes; k++) {
            write_words(a, n);
            __asm__ volatile("" ::: "memory");
        }
        double t = now() - t0;
        if (t < best_w) best_w = t;
        sink ^= a[0];
    }

    double total = (double)bytes * (double)passes;
    printf("%zu %.3f %.3f\n", bytes, total / best_r / 1e9, total / best_w / 1e9);
    free(a);
    return 0;
}
