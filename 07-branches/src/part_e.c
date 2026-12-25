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

static uint32_t rng_state = 0x1234567u;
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

__attribute__((noinline)) static int f0(int x) { return x + 0; }
__attribute__((noinline)) static int f1(int x) { return x * 3 + 1; }
__attribute__((noinline)) static int f2(int x) { return x ^ 0x55; }
__attribute__((noinline)) static int f3(int x) { return x * 5 - 2; }
__attribute__((noinline)) static int f4(int x) { return x + (x >> 1); }
__attribute__((noinline)) static int f5(int x) { return (x << 1) ^ 7; }
__attribute__((noinline)) static int f6(int x) { return x * 7 + 3; }
__attribute__((noinline)) static int f7(int x) { return x - 11; }

typedef int (*fn_t)(int);
fn_t fns[8] = {f0, f1, f2, f3, f4, f5, f6, f7};

__attribute__((noinline))
static int switch_dispatch(int sel, int x) {
    switch (sel & 7) {
    case 0: return f0(x) + 0;
    case 1: return f1(x) + 1;
    case 2: return f2(x) + 2;
    case 3: return f3(x) + 3;
    case 4: return f4(x) + 4;
    case 5: return f5(x) + 5;
    case 6: return f6(x) + 6;
    case 7: return f7(x) + 7;
    default: return -1;
    }
}

__attribute__((noinline))
static int ptr_dispatch(int sel, int x) {
    return fns[sel & 7](x) + (sel & 7);
}

static int seq_const[N], seq_cycle[N], seq_random[N];

static void fill_sequences(void) {
    rng_state = 0x13579bdfu;
    for (int i = 0; i < N; i++) {
        seq_const[i] = 3;
        seq_cycle[i] = i & 7;
        seq_random[i] = (int)(rng() & 7u);
    }
}

static void bench(const char *kind, const char *seqname, const int *seq) {
    double t[5];
    long long chk = 0;
    volatile int sink;
    int mode = !strcmp(kind, "direct") ? 0 : !strcmp(kind, "switch") ? 1 : 2;
    int x = 17;

#define RUN_BODY(STEP) do { \
        for (int r = 0; r < 5; r++) { \
            long long acc = 0; \
            x = 17; \
            double t0 = now(); \
            for (int i = 0; i < N; i++) { \
                STEP; \
                acc += x; \
            } \
            t[r] = now() - t0; \
            chk += acc; \
        } \
    } while (0)

    if (mode == 0) {
        for (int i = 0; i < N; i++) x = f3(x);
        RUN_BODY(x = f3(x));
    } else if (mode == 1) {
        for (int i = 0; i < N; i++) x = switch_dispatch(seq[i], x);
        RUN_BODY(x = switch_dispatch(seq[i], x));
    } else {
        for (int i = 0; i < N; i++) x = ptr_dispatch(seq[i], x);
        RUN_BODY(x = ptr_dispatch(seq[i], x));
    }
#undef RUN_BODY
    sink = x;
    qsort(t, 5, sizeof t[0], cmpd);
    printf("%s,%s,%.4f,%lld\n", kind, seqname, t[2] * 1e9 / N, chk);
    (void)sink;
}

__attribute__((noinline, cold))
static void rare_error(int code) {
    fprintf(stderr, "rare error: %d\n", code);
}

__attribute__((noinline))
static int hot_work(int n) {
    int s = 0;
    for (int i = 0; i < n; i++) {
        if (i == n - 1) rare_error(i);
        s += i & 255;
    }
    return s;
}

int main(int argc, char **argv) {
    if (argc > 1 && !strcmp(argv[1], "cold")) {
        int n = argc > 2 ? atoi(argv[2]) : 1000;
        printf("%d\n", hot_work(n));
        return 0;
    }
    fill_sequences();
    const char *names[3] = {"constant", "cycle", "random"};
    const int *seqs[3] = {seq_const, seq_cycle, seq_random};
    for (int s = 0; s < 3; s++) {
        bench("direct", names[s], seqs[s]);
        bench("switch", names[s], seqs[s]);
        bench("pointer", names[s], seqs[s]);
    }
    return 0;
}
