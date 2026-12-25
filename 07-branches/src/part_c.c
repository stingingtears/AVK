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

static uint32_t rng_state = 246813579u;
static uint32_t rng(void) {
    uint32_t x = rng_state;
    x ^= x << 13; x ^= x >> 17; x ^= x << 5;
    rng_state = x;
    return x;
}

static int cmpd(const void *a, const void *b) {
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

/* 1. ASCII-таблица против сравнений */
static uint8_t ascii_tab[256];
static unsigned char text_buf[N];

__attribute__((noinline))
static long long ascii_compare(const unsigned char *s, size_t n) {
    long long c = 0;
    for (size_t i = 0; i < n; i++) {
        unsigned v = (unsigned)(s[i] - 'a');
        c += (v <= 25);
    }
    return c;
}

__attribute__((noinline))
static long long ascii_table(const unsigned char *s, size_t n) {
    long long c = 0;
    for (size_t i = 0; i < n; i++) c += ascii_tab[s[i]];
    return c;
}

/* 2. Разделение buy/sell */
struct order { int x; int32_t side; };
static struct order orders[N];
static int buy[N + 1], sell[N + 1];

__attribute__((noinline))
static long long process_branchy(const struct order *o, size_t n) {
    long long total = 0;
    for (size_t i = 0; i < n; i++) {
        if (o[i].side) total += o[i].x;
        else total -= o[i].x;
    }
    return total;
}

__attribute__((noinline))
static void partition_branchless(const struct order *o, size_t n,
                                 int *b, int *s, size_t *nb, size_t *ns) {
    size_t ib = 0, is = 0;
    for (size_t i = 0; i < n; i++) {
        int isb = (o[i].side != 0);
        b[ib] = o[i].x; ib += (size_t)isb;
        s[is] = o[i].x; is += (size_t)!isb;
    }
    *nb = ib; *ns = is;
}

__attribute__((noinline))
static long long process_homogeneous(const int *b, size_t nb, const int *s, size_t ns) {
    long long total = 0;
    for (size_t i = 0; i < nb; i++) total += b[i];
    for (size_t i = 0; i < ns; i++) total -= s[i];
    return total;
}

/* 3. Булевы флаги */
static uint8_t cond_arr[N];
static int val_arr[N];

__attribute__((noinline))
static int inc_if(const uint8_t *c, size_t n) {
    int x = 0;
    for (size_t i = 0; i < n; i++) if (c[i]) x++;
    return x;
}
__attribute__((noinline))
static int inc_arith(const uint8_t *c, size_t n) {
    int x = 0;
    for (size_t i = 0; i < n; i++) x += c[i] != 0;
    return x;
}
__attribute__((noinline))
static long long zero_if(const uint8_t *c, const int *v, size_t n) {
    long long s = 0;
    for (size_t i = 0; i < n; i++) {
        int x = v[i];
        if (c[i]) x = 0;
        s += x;
    }
    return s;
}
__attribute__((noinline))
static long long zero_arith(const uint8_t *c, const int *v, size_t n) {
    long long s = 0;
    for (size_t i = 0; i < n; i++) {
        int m = -(int)(c[i] != 0);
        int x = v[i] & ~m;
        s += x;
    }
    return s;
}

static void init_c(void) {
    memset(ascii_tab, 0, sizeof ascii_tab);
    for (int c = 'a'; c <= 'z'; c++) ascii_tab[c] = 1;
    for (int i = 0; i < N; i++) {
        uint32_t r = rng() % 100;
        text_buf[i] = r < 70 ? (unsigned char)('a' + (rng() % 26))
                             : (unsigned char)(rng() & 0xff);
        orders[i].x = (int)(rng() % 2001u) - 1000;
        orders[i].side = (int32_t)(rng() & 1u);
        cond_arr[i] = (uint8_t)(rng() & 1u);
        val_arr[i] = (int)(rng() % 2001u) - 1000;
    }
}

static void run_c(const char *what) {
    init_c();
    if (!strcmp(what, "ascii")) {
        double t[5]; long long chk = 0;
        for (int r = 0; r < 5; r++) {
            double t0 = now();
            chk = ascii_compare(text_buf, N);
            t[r] = now() - t0;
        }
        qsort(t, 5, sizeof t[0], cmpd);
        printf("ascii,compare,%.4f,0.0000,%lld\n", t[2] * 1e9 / N, chk);
        for (int r = 0; r < 5; r++) {
            double t0 = now();
            chk = ascii_table(text_buf, N);
            t[r] = now() - t0;
        }
        qsort(t, 5, sizeof t[0], cmpd);
        printf("ascii,table,%.4f,0.0000,%lld\n", t[2] * 1e9 / N, chk);
        return;
    }
    if (!strcmp(what, "partition")) {
        long long chk = process_branchy(orders, N);
        double t[5];
        for (int r = 0; r < 5; r++) {
            double t0 = now();
            chk = process_branchy(orders, N);
            t[r] = now() - t0;
        }
        qsort(t, 5, sizeof t[0], cmpd);
        printf("partition,one_loop,%.4f,0.0000,%lld\n", t[2] * 1e9 / N, chk);
        double tp[5], th[5];
        for (int r = 0; r < 5; r++) {
            size_t nb = 0, ns = 0;
            double t0 = now();
            partition_branchless(orders, N, buy, sell, &nb, &ns);
            double t1 = now();
            chk = process_homogeneous(buy, nb, sell, ns);
            double t2 = now();
            tp[r] = (t1 - t0) * 1e9 / N;
            th[r] = (t2 - t1) * 1e9 / N;
        }
        qsort(tp, 5, sizeof tp[0], cmpd);
        qsort(th, 5, sizeof th[0], cmpd);
        printf("partition,split,%.4f,%.4f,%lld\n", tp[2] + th[2], tp[2], chk);
        return;
    }
    if (!strcmp(what, "flags")) {
        double t[5]; long long chk = 0;
        for (int r = 0; r < 5; r++) {
            double t0 = now(); chk = inc_if(cond_arr, N); t[r] = now() - t0;
        }
        qsort(t, 5, sizeof t[0], cmpd);
        printf("flags,inc_if,%.4f,0.0000,%lld\n", t[2] * 1e9 / N, chk);
        for (int r = 0; r < 5; r++) {
            double t0 = now(); chk = inc_arith(cond_arr, N); t[r] = now() - t0;
        }
        qsort(t, 5, sizeof t[0], cmpd);
        printf("flags,inc_arith,%.4f,0.0000,%lld\n", t[2] * 1e9 / N, chk);
        for (int r = 0; r < 5; r++) {
            double t0 = now(); chk = zero_if(cond_arr, val_arr, N); t[r] = now() - t0;
        }
        qsort(t, 5, sizeof t[0], cmpd);
        printf("flags,zero_if,%.4f,0.0000,%lld\n", t[2] * 1e9 / N, chk);
        for (int r = 0; r < 5; r++) {
            double t0 = now(); chk = zero_arith(cond_arr, val_arr, N); t[r] = now() - t0;
        }
        qsort(t, 5, sizeof t[0], cmpd);
        printf("flags,zero_arith,%.4f,0.0000,%lld\n", t[2] * 1e9 / N, chk);
        return;
    }
}

int main(int argc, char **argv) {
    if (argc >= 2) {
        run_c(argv[1]);
        return 0;
    }
    fprintf(stderr, "usage: %s ascii|partition|flags\n", argv[0]);
    return 2;
}
