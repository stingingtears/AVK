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
    DWORD idx = si.dwNumberOfProcessors > 4 ? 4 : 0; /* не CPU 0: там прерывания */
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

static uint64_t rng_state = 88172645463325252ull;
static uint64_t rng(void) {
    rng_state ^= rng_state << 13;
    rng_state ^= rng_state >> 7;
    rng_state ^= rng_state << 17;
    return rng_state;
}

/* Оценка частоты ядра по цепочке из 16 зависимых add (latency 1 такт).
   Нужна только чтобы перевести нс в такты без perf. */
static double core_ghz(void) {
    const long n = 2000000;
    volatile uint64_t sink = 0;
    double best = 1e30;
    for (int r = 0; r < 3; r++) {
        uint64_t x = 3;
        double t0 = now();
        for (long i = 0; i < n; i++) {
#define ADD16(s) s; s; s; s; s; s; s; s; s; s; s; s; s; s; s; s
            ADD16(__asm__ volatile("add %0, %0" : "+r"(x)));
#undef ADD16
        }
        double dt = now() - t0;
        sink ^= x;
        if (dt < best) best = dt;
    }
    (void)sink;
    return (16.0 * (double)n) / best / 1e9;
}

int main(int argc, char **argv) {
    pin_cpu();
    size_t bytes = argc > 1 ? (size_t)strtoull(argv[1], NULL, 0)
                            : (size_t)1 << 20;
    bytes -= bytes % sizeof(size_t);
    if (bytes < sizeof(size_t)) return 1;
    size_t n = bytes / sizeof(size_t);
    size_t *p = malloc(n * sizeof *p);
    if (!p) return 1;
    for (size_t i = 0; i < n; i++) p[i] = i;
    for (size_t i = n - 1; i > 0; i--) {
        size_t j = (size_t)(rng() % i);
        size_t t = p[i];
        p[i] = p[j];
        p[j] = t;
    }
    volatile size_t sink = 0;
    size_t i = 0;
    for (size_t k = 0; k < n; k++) i = p[i];
    sink ^= i;

    long probe = 100000;
    i = 0;
    double t0 = now();
    for (long k = 0; k < probe; k++) i = p[i];
    double per = (now() - t0) / (double)probe;
    long steps = (long)(0.25 / per);
    if (steps < 100000) steps = 100000;
    if (steps > 200000000) steps = 200000000;

    double t[3];
    for (int r = 0; r < 3; r++) {
        i = 0;
        double a = now();
        for (long k = 0; k < steps; k++) i = p[i];
        t[r] = now() - a;
        sink ^= i;
    }
    double best = t[0] < t[1] ? t[0] : t[1];
    if (t[2] < best) best = t[2];
    double freq = core_ghz();
    double ns = best * 1e9 / steps;
    printf("%zu %.6f %.6f %.3f\n", bytes, ns, ns * freq, freq);
    free(p);
    return 0;
}
