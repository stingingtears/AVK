#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define N 1000000

static int32_t a[N], b[N], c[N];
static volatile int32_t sink;

__attribute__((noinline))
void add_arrays(int32_t *x, const int32_t *y, const int32_t *z, size_t n) {
    for (size_t i = 0; i < n; i++) x[i] = y[i] + z[i];
}

static double now(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + ts.tv_nsec * 1e-9;
}

static int cmpd(const void *p, const void *q) {
    double x = *(const double *)p, y = *(const double *)q;
    return (x > y) - (x < y);
}

int main(void) {
    for (int i = 0; i < N; i++) {
        b[i] = i * 3 - 7;
        c[i] = (i ^ 0x5a5a) - 1000;
    }
    double t[5];
    for (int r = 0; r < 5; r++) {
        double t0 = now();
        add_arrays(a, b, c, N);
        t[r] = now() - t0;
        sink = a[N - 1];
    }
    qsort(t, 5, sizeof t[0], cmpd);
    printf("%.4f %d\n", t[2] * 1e9 / N, (int)sink);
    return 0;
}
