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
#define N_SMALL 1000

static uint8_t a_rand[N], a_sorted[N], a_small_rand[N_SMALL], a_small_sorted[N_SMALL];

static uint32_t rng_state = 123456789u;
static uint32_t rng(void) {
    uint32_t x = rng_state;
    x ^= x << 13;
    x ^= x >> 17;
    x ^= x << 5;
    rng_state = x;
    return x;
}

static int cmp_u8(const void *a, const void *b) {
    return (int)*(const uint8_t *)a - (int)*(const uint8_t *)b;
}

static void init_data(void) {
    for (int i = 0; i < N; i++) a_rand[i] = (uint8_t)(rng() % 100);
    memcpy(a_sorted, a_rand, N);
    qsort(a_sorted, N, 1, cmp_u8);
    for (int i = 0; i < N_SMALL; i++) a_small_rand[i] = (uint8_t)(rng() % 100);
    memcpy(a_small_sorted, a_small_rand, N_SMALL);
    qsort(a_small_sorted, N_SMALL, 1, cmp_u8);
}

__attribute__((noinline))
static long long sum_if(const uint8_t *a, size_t n, int P) {
    long long s = 0;
    for (size_t i = 0; i < n; i++)
        if (a[i] < P) s += a[i];
    return s;
}

__attribute__((noinline))
static long long sum_ternary(const uint8_t *a, size_t n, int P) {
    long long s = 0;
    for (size_t i = 0; i < n; i++)
        s += (a[i] < P) ? a[i] : 0;
    return s;
}

__attribute__((noinline))
static long long sum_arith(const uint8_t *a, size_t n, int P) {
    long long s = 0;
    for (size_t i = 0; i < n; i++)
        s += (long long)a[i] * (long long)(a[i] < P);
    return s;
}

__attribute__((noinline))
static long long sum_all(const uint8_t *a, size_t n) {
    long long s = 0;
    for (size_t i = 0; i < n; i++) s += a[i];
    return s;
}

static int cmpd(const void *a, const void *b) {
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

static long long run_sum(const char *which, const uint8_t *a, size_t n, int P) {
    if (!strcmp(which, "if")) return sum_if(a, n, P);
    if (!strcmp(which, "ternary")) return sum_ternary(a, n, P);
    if (!strcmp(which, "arith")) return sum_arith(a, n, P);
    if (!strcmp(which, "all")) return sum_all(a, n);
    fprintf(stderr, "unknown sum version %s\n", which);
    exit(2);
}

static void run_a(const char *which, int small_only, const char *small_out) {
    init_data();
    if (!small_only) {
        const char *names[2] = {"random", "sorted"};
        const uint8_t *arr[2] = {a_rand, a_sorted};
        for (int o = 0; o < 2; o++) {
            for (int P = 0; P <= 100; P += 5) {
                double t[5];
                long long chk = 0;
                chk = run_sum(which, arr[o], N, P); /* прогрев */
                for (int r = 0; r < 5; r++) {
                    double t0 = now();
                    chk = run_sum(which, arr[o], N, P);
                    t[r] = now() - t0;
                }
                qsort(t, 5, sizeof t[0], cmpd);
                printf("%s,%s,%d,%.4f,%lld\n", which, names[o], P,
                       t[2] * 1e9 / N, chk);
            }
        }
    }
    if (small_out) {
        FILE *f = fopen(small_out, "w");
        if (!f) exit(1);
        const char *names[2] = {"random", "sorted"};
        const uint8_t *arr[2] = {a_small_rand, a_small_sorted};
        for (int o = 0; o < 2; o++) {
            double t[5];
            long long chk = 0;
            for (int rep = 0; rep < 1000; rep++)
                chk += run_sum(which, arr[o], N_SMALL, 50); /* прогрев */
            for (int r = 0; r < 5; r++) {
                double t0 = now();
                for (int rep = 0; rep < 1000; rep++)
                    chk += run_sum(which, arr[o], N_SMALL, 50);
                t[r] = now() - t0;
            }
            qsort(t, 5, sizeof t[0], cmpd);
            fprintf(f, "%s,%s,50,%.4f,%lld\n", which, names[o],
                    t[2] * 1e9 / (N_SMALL * 1000.0), chk);
        }
        fclose(f);
    }
}

/* Один порог и один порядок: используется для профиля PGO и его проверки. */
static void run_one(const char *which, const char *order, int P) {
    init_data();
    const uint8_t *arr = !strcmp(order, "sorted") ? a_sorted : a_rand;
    long long chk = run_sum(which, arr, N, P); /* прогрев */
    double t[5];
    for (int r = 0; r < 5; r++) {
        double t0 = now();
        chk = run_sum(which, arr, N, P);
        t[r] = now() - t0;
    }
    qsort(t, 5, sizeof t[0], cmpd);
    printf("one,%s,%s,%d,%.4f,%lld\n", which, order, P,
           t[2] * 1e9 / N, chk);
}

int main(int argc, char **argv) {
    if (argc >= 3 && !strcmp(argv[1], "a")) {
        run_a(argv[2], 0, NULL);
        return 0;
    }
    if (argc >= 4 && !strcmp(argv[1], "a_small")) {
        run_a(argv[2], 1, argv[3]);
        return 0;
    }
    if (argc >= 5 && !strcmp(argv[1], "a_one")) {
        run_one(argv[2], argv[3], atoi(argv[4]));
        return 0;
    }
    fprintf(stderr, "usage: %s a <which> | a_small <which> <out.csv>\n",
            argv[0]);
    return 2;
}
