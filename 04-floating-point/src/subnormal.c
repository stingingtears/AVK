#define _POSIX_C_SOURCE 200809L
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <xmmintrin.h>

#ifndef N
#define N 1000000L
#endif

static volatile float sink;

static double now(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + ts.tv_nsec * 1e-9;
}

__attribute__((noinline))
static double run_loop(float start, float factor, long n) {
    float x = start;
    double t0 = now();
    for (long i = 0; i < n; i++)
        x *= factor;
    double t = now() - t0;
    sink = x;
    return t;
}

static int cmp_double(const void *a, const void *b) {
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

int main(void) {
    volatile float normal_start = 1.0f;
    volatile float sub_start = 1e-40f;
    volatile float factor_v = 1.000001f;
    float factor = factor_v;
    double t[5], med;

    printf("mode,kind,run,seconds,ns_per_iter\n");

    /* MXCSR по умолчанию: FTZ=0, DAZ=0 */
    unsigned old = _mm_getcsr();
    for (int kind = 0; kind < 2; kind++) {
        float start = kind ? sub_start : normal_start;
        const char *name = kind ? "subnormal" : "normal";
        for (int r = 1; r <= 5; r++) {
            double dt = run_loop(start, factor, N);
            t[r - 1] = dt;
            printf("default,%s,%d,%.9f,%.3f\n", name, r, dt, dt * 1e9 / N);
        }
        qsort(t, 5, sizeof t[0], cmp_double);
        med = t[2];
        printf("MEDIAN,default,%s,%.9f,%.3f\n", name, med, med * 1e9 / N);
    }

    /* FTZ (бит 15) и DAZ (бит 6) в MXCSR: 0x8000 | 0x0040 */
    _mm_setcsr(old | 0x8040u);
    for (int kind = 0; kind < 2; kind++) {
        float start = kind ? sub_start : normal_start;
        const char *name = kind ? "subnormal" : "normal";
        for (int r = 1; r <= 5; r++) {
            double dt = run_loop(start, factor, N);
            t[r - 1] = dt;
            printf("ftz_daz,%s,%d,%.9f,%.3f\n", name, r, dt, dt * 1e9 / N);
        }
        qsort(t, 5, sizeof t[0], cmp_double);
        med = t[2];
        printf("MEDIAN,ftz_daz,%s,%.9f,%.3f\n", name, med, med * 1e9 / N);
    }
    _mm_setcsr(old);
    return 0;
}
