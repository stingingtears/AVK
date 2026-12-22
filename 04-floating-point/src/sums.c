#include <float.h>
#include <math.h>
#include <stdio.h>

#define N 10000000

static float sum_forward(void) {
    float s = 0.0f;
    for (int i = 1; i <= N; i++)
        s += 1.0f / (float)i;
    return s;
}

static float sum_backward(void) {
    float s = 0.0f;
    for (int i = N; i >= 1; i--)
        s += 1.0f / (float)i;
    return s;
}

static float pairwise(int lo, int hi) {
    if (lo > hi) return 0.0f;
    if (lo == hi) return 1.0f / (float)lo;
    int mid = lo + (hi - lo) / 2;
    return pairwise(lo, mid) + pairwise(mid + 1, hi);
}

static float sum_pairwise(void) {
    return pairwise(1, N);
}

static float sum_kahan(void) {
    float s = 0.0f;
    float c = 0.0f;
    for (int i = 1; i <= N; i++) {
        float y = 1.0f / (float)i - c;
        float t = s + y;
        c = (t - s) - y;
        s = t;
    }
    return s;
}

static long double sum_reference(void) {
    long double s = 0.0L;
    for (int i = 1; i <= N; i++)
        s += 1.0L / (long double)i;
    return s;
}

static void report(const char *name, float got, long double ref) {
    long double rel = fabsl(((long double)got - ref) / ref);
    printf("%-10s %.10g   %.6Le\n", name, (double)got, rel);
}

int main(void) {
    long double ref = sum_reference();
    printf("reference  %.17Lg\n", ref);
    report("forward", sum_forward(), ref);
    report("backward", sum_backward(), ref);
    report("pairwise", sum_pairwise(), ref);
    report("kahan", sum_kahan(), ref);
    return 0;
}
