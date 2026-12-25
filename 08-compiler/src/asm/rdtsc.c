#include <stdint.h>
#include <stdio.h>
#include <time.h>
#include <x86intrin.h>

#define N 10000000

struct node { struct node *next; };
static struct node nodes[1024];
static volatile uint64_t sink;

static inline uint64_t tsc_begin(void) {
    unsigned lo, hi;
    __asm__ volatile("lfence; rdtsc" : "=a"(lo), "=d"(hi));
    return ((uint64_t)hi << 32) | lo;
}

static inline uint64_t tsc_end(void) {
    unsigned lo, hi, aux;
    __asm__ volatile("rdtscp; lfence" : "=a"(lo), "=d"(hi), "=c"(aux));
    return ((uint64_t)hi << 32) | lo;
}

static inline uint64_t tsc_plain(void) {
    unsigned lo, hi;
    __asm__ volatile("rdtsc" : "=a"(lo), "=d"(hi));
    return ((uint64_t)hi << 32) | lo;
}

static double now(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + ts.tv_nsec * 1e-9;
}

static uint64_t median(uint64_t *v, int n) {
    for (int i = 0; i < n; i++)
        for (int j = i + 1; j < n; j++)
            if (v[j] < v[i]) { uint64_t t = v[i]; v[i] = v[j]; v[j] = t; }
    return v[n / 2];
}

int main(void) {
    for (int i = 0; i < 1024; i++) nodes[i].next = &nodes[(i + 1) % 1024];

    double w0 = now();
    uint64_t c0 = tsc_begin();
    while (now() - w0 < 0.20) {}
    double w1 = now();
    uint64_t c1 = tsc_end();
    double hz = (double)(c1 - c0) / (w1 - w0);
    printf("tsc_hz=%.3f GHz\n", hz / 1e9);

    uint64_t a = tsc_plain();
    uint64_t b = (uint64_t)__rdtsc();
    printf("asm=%llu intrin=%llu diff=%lld\n",
           (unsigned long long)a, (unsigned long long)b, (long long)(b - a));

    uint64_t e[5], d[5], e_ns[5], d_ns[5];
    for (int r = 0; r < 5; r++) {
        sink = (uint64_t)__rdtsc();
        uint64_t t0 = tsc_begin();
        double n0 = now();
        for (long i = 0; i < N; i++) __asm__ volatile("" ::: "memory");
        double n1 = now();
        uint64_t t1 = tsc_end();
        e[r] = t1 - t0;
        e_ns[r] = (uint64_t)((n1 - n0) * 1e9);

        struct node *p = &nodes[0];
        t0 = tsc_begin();
        n0 = now();
        for (long i = 0; i < N; i++) p = p->next;
        n1 = now();
        t1 = tsc_end();
        d[r] = t1 - t0;
        d_ns[r] = (uint64_t)((n1 - n0) * 1e9);
        sink ^= (uintptr_t)p;
    }
    printf("empty_ticks_per_iter=%.3f empty_ns_per_iter=%.3f\n",
           (double)median(e, 5) / N, (double)median(e_ns, 5) / N);
    printf("dep_ticks_per_iter=%.3f dep_ns_per_iter=%.3f\n",
           (double)median(d, 5) / N, (double)median(d_ns, 5) / N);
    printf("sink=%llu\n", (unsigned long long)sink);
    return 0;
}
