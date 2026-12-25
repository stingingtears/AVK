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

#define N 1000000

static int xs[N], ys[N];
static long long out[N];
static uint32_t rng_state = 987654321u;
static uint32_t rng(void) {
    uint32_t x = rng_state;
    x ^= x << 13; x ^= x >> 17; x ^= x << 5;
    rng_state = x;
    return x;
}

/* ---- absdiff ---- */
__attribute__((noinline)) static int absdiff_branchy(int x, int y) {
    if (x < y) return y - x;
    return x - y;
}
__attribute__((noinline)) static int absdiff_ternary(int x, int y) {
    return (x < y) ? y - x : x - y;
}
__attribute__((noinline)) static int absdiff_mask(int x, int y) {
    long long d = (long long)x - (long long)y;
    long long m = d >> 63;
    return (int)((d ^ m) - m);
}

/* ---- relu ---- */
__attribute__((noinline)) static int relu_branchy(int x) {
    if (x >= 0) return x;
    return 0;
}
__attribute__((noinline)) static int relu_ternary(int x) {
    return (x >= 0) ? x : 0;
}
__attribute__((noinline)) static int relu_mask(int x) {
    int m = -(x >= 0);
    return x & m;
}

/* ---- max ---- */
__attribute__((noinline)) static int max_branchy(int x, int y) {
    if (x > y) return x;
    return y;
}
__attribute__((noinline)) static int max_ternary(int x, int y) {
    return (x > y) ? x : y;
}
__attribute__((noinline)) static int max_mask(int x, int y) {
    int m = -(x > y);
    return (x & m) | (y & ~m);
}

/* ---- short-circuit ---- */
__attribute__((noinline)) void add_if(long long *p, long long a) {
    if (p != NULL && a > 0) *p += a;
}
__attribute__((noinline)) void add_goto(long long *p, long long a) {
    if (p == NULL) goto out;
    if (a <= 0) goto out;
    *p += a;
out: ;
}
__attribute__((noinline)) void add_safe_branchless(long long *p, long long a) {
    if (p == NULL) return;
    long long m = -(a > 0);
    *p += a & m;
}

static int cmpd(const void *a, const void *b) {
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

static void fill_dataset(int func, const char *ds) {
    rng_state = 12345u + (uint32_t)func * 1000u;
    if (!strcmp(ds, "random")) {
        for (int i = 0; i < N; i++) {
            xs[i] = (int)(rng() % 20001u) - 10000;
            ys[i] = (int)(rng() % 20001u) - 10000;
        }
    } else if (!strcmp(ds, "fixed")) {
        for (int i = 0; i < N; i++) {
            if (func == 0) {            /* absdiff: x < y всегда */
                xs[i] = -9000 + (int)(rng() % 4000u);
                ys[i] = 1000 + (int)(rng() % 4000u);
            } else if (func == 1) {     /* relu: x >= 0 всегда */
                xs[i] = (int)(rng() % 10000u);
                ys[i] = 0;
            } else {                    /* max: x > y всегда */
                xs[i] = 1000 + (int)(rng() % 4000u);
                ys[i] = -9000 + (int)(rng() % 4000u);
            }
        }
    } else {                            /* alternating */
        for (int i = 0; i < N; i++) {
            int on = (i & 1) == 0;
            if (func == 0) {
                xs[i] = on ? -500 - (int)(rng() % 100u) : 500 + (int)(rng() % 100u);
                ys[i] = on ? 500 + (int)(rng() % 100u) : -500 - (int)(rng() % 100u);
            } else if (func == 1) {
                xs[i] = on ? (int)(rng() % 1000u) : -(int)(rng() % 1000u);
                ys[i] = 0;
            } else {
                xs[i] = on ? 1000 + (int)(rng() % 100u) : -1000 - (int)(rng() % 100u);
                ys[i] = on ? -1000 - (int)(rng() % 100u) : 1000 + (int)(rng() % 100u);
            }
        }
    }
}

#define TIMED_CALL(EXPR) do { \
    double t[5]; long long chk = 0; \
    for (int r = 0; r < 5; r++) { \
        double t0 = now(); \
        for (int i = 0; i < N; i++) chk += (long long)(EXPR); \
        t[r] = now() - t0; \
    } \
    qsort(t, 5, sizeof t[0], cmpd); \
    printf("%s,%s,%s,%.4f,%lld\n", funcname, impl, ds, t[2] * 1e9 / N, chk); \
} while (0)

static void bench_b(const char *funcname, int func, const char *ds,
                    const char *impl, const char *line) {
    fill_dataset(func, ds);
    if (func == 0) {
        if (!strcmp(impl, "branchy")) TIMED_CALL(absdiff_branchy(xs[i], ys[i]));
        else if (!strcmp(impl, "ternary")) TIMED_CALL(absdiff_ternary(xs[i], ys[i]));
        else TIMED_CALL(absdiff_mask(xs[i], ys[i]));
    } else if (func == 1) {
        if (!strcmp(impl, "branchy")) TIMED_CALL(relu_branchy(xs[i]));
        else if (!strcmp(impl, "ternary")) TIMED_CALL(relu_ternary(xs[i]));
        else TIMED_CALL(relu_mask(xs[i]));
    } else {
        if (!strcmp(impl, "branchy")) TIMED_CALL(max_branchy(xs[i], ys[i]));
        else if (!strcmp(impl, "ternary")) TIMED_CALL(max_ternary(xs[i], ys[i]));
        else TIMED_CALL(max_mask(xs[i], ys[i]));
    }
    (void)line;
}

static long long avals[N];
static double shortcircuit_time(const char *impl) {
    double t[5];
    long long acc = 0;
    rng_state = 777u;
    for (int i = 0; i < N; i++)
        avals[i] = (long long)(rng() % 2001u) - 1000; /* ~50% > 0 */
    for (int r = 0; r < 5; r++) {
        long long v = 1;
        double t0 = now();
        if (!strcmp(impl, "if")) {
            for (int i = 0; i < N; i++) add_if(&v, avals[i]);
        } else if (!strcmp(impl, "goto")) {
            for (int i = 0; i < N; i++) add_goto(&v, avals[i]);
        } else {
            for (int i = 0; i < N; i++) add_safe_branchless(&v, avals[i]);
        }
        t[r] = now() - t0;
        acc += v;
    }
    qsort(t, 5, sizeof t[0], cmpd);
    printf("add,%s,random,%.4f,%lld\n", impl, t[2] * 1e9 / N, acc);

    /* проверка безопасности NULL и a <= 0 */
    long long z = 42;
    add_if(NULL, 5);
    add_goto(NULL, 5);
    add_safe_branchless(NULL, 5);
    add_if(&z, -5);
    add_safe_branchless(&z, -5);
    if (z != 42) {
        fprintf(stderr, "short-circuit check failed: z=%lld\n", z);
        exit(3);
    }
    return t[2];
}

int main(int argc, char **argv) {
    if (argc < 2) return 2;
    if (!strcmp(argv[1], "b")) {
        const char *ds = argc > 2 ? argv[2] : "random";
        const char *only = argc > 3 ? argv[3] : NULL;
        const char *funcs[3] = {"absdiff", "relu", "max"};
        const char *impls[3] = {"branchy", "ternary", "mask"};
        for (int f = 0; f < 3; f++)
            for (int i = 0; i < 3; i++)
                if (!only || !strcmp(only, impls[i]))
                    bench_b(funcs[f], f, ds, impls[i], NULL);
        return 0;
    }
    if (!strcmp(argv[1], "shortcircuit")) {
        if (argc < 3) return 2;
        shortcircuit_time(argv[2]);
        return 0;
    }
    return 2;
}
