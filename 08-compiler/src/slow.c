#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#ifdef _WIN32
#include <windows.h>
#endif

#define N 100000000

static double now(void) {
#ifdef _WIN32
    LARGE_INTEGER f, t;
    QueryPerformanceFrequency(&f);
    QueryPerformanceCounter(&t);
    return (double)t.QuadPart / (double)f.QuadPart;
#else
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + ts.tv_nsec * 1e-9;
#endif
}

int main(void) {
    uint8_t *a = malloc(N);
    if (!a) return 1;
    for (size_t i = 0; i < N; i++) a[i] = (uint8_t)(i * 37 + 11);
    double t[5];
    uint64_t sum = 0;
    for (int r = 0; r < 5; r++) {
        double t0 = now();
        uint64_t s = 0;
        for (size_t i = 0; i < N; i++) s += a[i];
        t[r] = now() - t0;
        sum += s;
    }
    for (int i = 0; i < 5; i++)
        for (int j = i + 1; j < 5; j++)
            if (t[j] < t[i]) {
                double v = t[i]; t[i] = t[j]; t[j] = v;
            }
    printf("%.6f %llu\n", t[2], (unsigned long long)sum);
    free(a);
    return 0;
}
