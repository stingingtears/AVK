#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#ifdef _WIN32
#include <windows.h>
static double now(void) {
    LARGE_INTEGER f, t;
    QueryPerformanceFrequency(&f);
    QueryPerformanceCounter(&t);
    return (double)t.QuadPart / (double)f.QuadPart;
}
#else
static double now(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + ts.tv_nsec * 1e-9;
}
#endif

#define QN 1000000
#define REPS 5

static uint32_t rng_state = 0x12345678u;
static uint32_t rng(void) {
    uint32_t x = rng_state;
    x ^= x << 13;
    x ^= x >> 17;
    x ^= x << 5;
    rng_state = x;
    return x;
}

static int cmpd(const void *a, const void *b) {
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

/* Обычный lower_bound: ветка на каждом уровне. */
__attribute__((noinline))
static size_t lb_branchy(const uint32_t *a, size_t n, uint32_t key) {
    size_t lo = 0, hi = n;
    while (lo < hi) {
        size_t mid = lo + ((hi - lo) >> 1);
        if (a[mid] < key)
            lo = mid + 1;
        else
            hi = mid;
    }
    return lo;
}

/* branchless lower_bound для n = 2^e: на каждом шаге длина ровно
   делится пополам, выбор половины делается маской без перехода. */
__attribute__((noinline))
static size_t lb_branchless(const uint32_t *a, size_t n, uint32_t key) {
    size_t base = 0, len = n;
    while (len > 1) {
        size_t half = len >> 1;
        size_t mask = -(size_t)(a[base + half - 1] < key);
        base += half & mask;
        len = half;
    }
    return base + (a[base] < key);
}

/* То же, но перед выбором половины предвыбираем обе возможные
   следующие позиции (массив выделен с запасом, адреса в границах). */
__attribute__((noinline))
static size_t lb_prefetch(const uint32_t *a, size_t n, uint32_t key) {
    size_t base = 0, len = n;
    while (len > 1) {
        size_t half = len >> 1;
        size_t off = half >> 1;
        __builtin_prefetch(a + base + off, 0, 1);
        __builtin_prefetch(a + base + half + off, 0, 1);
        size_t mask = -(size_t)(a[base + half - 1] < key);
        base += half & mask;
        len = half;
    }
    return base + (a[base] < key);
}

/* Eytzinger layout: узлы дерева в BFS-порядке в b[1..2n-1]. */
static void build_eytz(uint32_t *b, const uint32_t *a, size_t lo, size_t hi,
                       size_t idx) {
    if (lo >= hi) return;
    size_t mid = (lo + hi) >> 1;
    b[idx] = a[mid];
    build_eytz(b, a, lo, mid, idx << 1);
    build_eytz(b, a, mid + 1, hi, (idx << 1) | 1);
}

__attribute__((noinline))
static size_t eytz_branchless(const uint32_t *b, size_t n, uint32_t key) {
    size_t lo = 0, hi = n, idx = 1, cnt = 0;
    while (lo < hi) {
        size_t mid = (lo + hi) >> 1;
        size_t mask = -(size_t)(b[idx] < key);
        cnt += (mid - lo + 1) & mask;
        lo = (lo & ~mask) | ((mid + 1) & mask);
        hi = (hi & mask) | (mid & ~mask);
        idx = (idx << 1) | (mask & 1);
    }
    return cnt;
}

__attribute__((noinline))
static size_t eytz_prefetch(const uint32_t *b, size_t n, uint32_t key) {
    size_t lo = 0, hi = n, idx = 1, cnt = 0;
    while (lo < hi) {
        size_t left = idx << 1;
        if (left < 2 * n) {
            __builtin_prefetch(b + left, 0, 1);
            __builtin_prefetch(b + left + 1, 0, 1);
        }
        size_t mid = (lo + hi) >> 1;
        size_t mask = -(size_t)(b[idx] < key);
        cnt += (mid - lo + 1) & mask;
        lo = (lo & ~mask) | ((mid + 1) & mask);
        hi = (hi & mask) | (mid & ~mask);
        idx = (idx << 1) | (mask & 1);
    }
    return cnt;
}

typedef size_t (*lb_fn)(const uint32_t *, size_t, uint32_t);

static void run_size(int e) {
    size_t n = (size_t)1 << e;
    /* +64 элемента запаса, чтобы prefetch не выходил за выделенный блок */
    uint32_t *a = malloc((n + 64) * sizeof *a);
    uint32_t *eytz = malloc((2 * n + 64) * sizeof *eytz);
    uint32_t *q = malloc(QN * sizeof *q);
    if (!a || !eytz || !q) {
        fprintf(stderr, "malloc failed at e=%d\n", e);
        exit(1);
    }
    for (size_t i = 0; i < n; i++) a[i] = (uint32_t)(2 * i);
    for (size_t i = 0; i < 64; i++) a[n + i] = 0;
    build_eytz(eytz, a, 0, n, 1);
    memset(eytz + 2 * n, 0, 64 * sizeof *eytz);

    rng_state = 0x9e3779b9u ^ (uint32_t)e;
    for (size_t i = 0; i < QN; i++) q[i] = rng() % (uint32_t)(2 * n + 2);

    const char *names[5] = {"branchy", "branchless", "prefetch",
                            "eytzinger", "eytz_prefetch"};
    lb_fn funcs[5] = {lb_branchy, lb_branchless, lb_prefetch,
                      eytz_branchless, eytz_prefetch};
    const uint32_t *bases[5] = {a, a, a, eytz, eytz};

    for (int v = 0; v < 5; v++) {
        double t[REPS];
        unsigned long long chk = 0;
        /* прогрев */
        for (size_t i = 0; i < QN; i++) chk += funcs[v](bases[v], n, q[i]);
        for (int r = 0; r < REPS; r++) {
            double t0 = now();
            unsigned long long c = 0;
            for (size_t i = 0; i < QN; i++) c += funcs[v](bases[v], n, q[i]);
            t[r] = now() - t0;
            chk += c;
        }
        qsort(t, REPS, sizeof t[0], cmpd);
        printf("%s,%d,%zu,%.4f,%d,%llu\n", names[v], e, n,
               t[REPS / 2] * 1e9 / QN, e, chk);
    }

    free(a);
    free(eytz);
    free(q);
}

int main(int argc, char **argv) {
    int e0 = 10, e1 = 24;
    if (argc == 3) {
        e0 = atoi(argv[1]);
        e1 = atoi(argv[2]);
    }
    for (int e = e0; e <= e1; e++) run_size(e);
    return 0;
}
