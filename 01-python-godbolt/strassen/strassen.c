#define _POSIX_C_SOURCE 200809L
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define MAXN 1024
#define RUNS 5

/* Порог: подматрицы не больше этого размера считаются обычным умножением.
 * Порог выбран перебором 8..512 (см. threshold-sweep.csv): 16 оказался
 * лучшим на этой машине при -O2. */
#ifndef STRASSEN_THRESHOLD
#define STRASSEN_THRESHOLD 16
#endif

static int n;
static double a[MAXN][MAXN], b[MAXN][MAXN];
static double c[MAXN][MAXN], ref[MAXN][MAXN];

static double now(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + ts.tv_nsec * 1e-9;
}

static void init(void) {
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++) {
            a[i][j] = (double)rand() / RAND_MAX;
            b[i][j] = (double)rand() / RAND_MAX;
        }
}

/* Эталон: обычное умножение, нужно для проверки и как базовый случай. */
static void naive(double out[MAXN][MAXN]) {
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++) {
            double s = 0;
            for (int k = 0; k < n; k++)
                s += a[i][k] * b[k][j];
            out[i][j] = s;
        }
}

/* ------------------------------------------------------------------ */
/* Штрассен.                                                           */
/*                                                                     */
/* Матрицы — плоские массивы double с шагом строки ld (leading        */
/* dimension), поэтому функция работает и с подматрицами больших      */
/* матриц, и с компактными временными блоками h x h.                  */
/*                                                                     */
/* Арена (bump allocator) для временных блоков: на каждом уровне      */
/* рекурсии нужно 7 блоков под M1..M7 и 2 под слагаемые/вычитаемые;   */
/* после возврата из вызова указатель арены откатывается, поэтому пик  */
/* памяти — < 4 * n^2 double.                                         */
/* ------------------------------------------------------------------ */

static double *ws = NULL;
static size_t ws_cap = 0;
static size_t ws_top = 0;

static void ws_ensure(size_t need) {
    if (ws_cap >= need) return;
    double *p = (double *)realloc(ws, need * sizeof(double));
    if (!p) {
        fprintf(stderr, "strassen: out of memory (%zu doubles)\n", need);
        exit(1);
    }
    ws = p;
    ws_cap = need;
}

static double *ws_alloc(size_t count) {
    if (ws_top + count > ws_cap) {
        fprintf(stderr, "strassen: workspace overflow\n");
        exit(1);
    }
    double *p = ws + ws_top;
    ws_top += count;
    return p;
}

/* R = X + signY * Y, все матрицы n x n с шагами строк ld*. */
static void mat_add(double *R, int ldr,
                    const double *X, int ldx,
                    const double *Y, int ldy,
                    int n, double signY) {
    for (int i = 0; i < n; i++) {
        double *r = R + (size_t)i * ldr;
        const double *x = X + (size_t)i * ldx;
        const double *y = Y + (size_t)i * ldy;
        for (int j = 0; j < n; j++)
            r[j] = x[j] + signY * y[j];
    }
}

/* Обычное умножение подматриц: C = A * B, порядок i-k-j (потоковый по j). */
static void naive_rec(double *C, int ldc,
                      const double *A, int lda,
                      const double *B, int ldb,
                      int n) {
    for (int i = 0; i < n; i++) {
        double *ci = C + (size_t)i * ldc;
        for (int j = 0; j < n; j++)
            ci[j] = 0.0;
        for (int k = 0; k < n; k++) {
            double aik = A[(size_t)i * lda + k];
            const double *bk = B + (size_t)k * ldb;
            for (int j = 0; j < n; j++)
                ci[j] += aik * bk[j];
        }
    }
}

static void strassen_rec(double *C, int ldc,
                         const double *A, int lda,
                         const double *B, int ldb,
                         int n) {
    if (n <= STRASSEN_THRESHOLD) {
        naive_rec(C, ldc, A, lda, B, ldb, n);
        return;
    }

    int h = n / 2;
    size_t mark = ws_top;
    size_t hh = (size_t)h * h;

    double *M1 = ws_alloc(hh), *M2 = ws_alloc(hh), *M3 = ws_alloc(hh);
    double *M4 = ws_alloc(hh), *M5 = ws_alloc(hh), *M6 = ws_alloc(hh);
    double *M7 = ws_alloc(hh);
    double *T1 = ws_alloc(hh), *T2 = ws_alloc(hh);

    const double *A11 = A;
    const double *A12 = A + h;
    const double *A21 = A + (size_t)h * lda;
    const double *A22 = A + (size_t)h * lda + h;

    const double *B11 = B;
    const double *B12 = B + h;
    const double *B21 = B + (size_t)h * ldb;
    const double *B22 = B + (size_t)h * ldb + h;

    /* M1 = (A11 + A22)(B11 + B22) */
    mat_add(T1, h, A11, lda, A22, lda, h, 1.0);
    mat_add(T2, h, B11, ldb, B22, ldb, h, 1.0);
    strassen_rec(M1, h, T1, h, T2, h, h);

    /* M2 = (A21 + A22) B11 */
    mat_add(T1, h, A21, lda, A22, lda, h, 1.0);
    strassen_rec(M2, h, T1, h, B11, ldb, h);

    /* M3 = A11 (B12 - B22) */
    mat_add(T1, h, B12, ldb, B22, ldb, h, -1.0);
    strassen_rec(M3, h, A11, lda, T1, h, h);

    /* M4 = A22 (B21 - B11) */
    mat_add(T1, h, B21, ldb, B11, ldb, h, -1.0);
    strassen_rec(M4, h, A22, lda, T1, h, h);

    /* M5 = (A11 + A12) B22 */
    mat_add(T1, h, A11, lda, A12, lda, h, 1.0);
    strassen_rec(M5, h, T1, h, B22, ldb, h);

    /* M6 = (A21 - A11)(B11 + B12) */
    mat_add(T1, h, A21, lda, A11, lda, h, -1.0);
    mat_add(T2, h, B11, ldb, B12, ldb, h, 1.0);
    strassen_rec(M6, h, T1, h, T2, h, h);

    /* M7 = (A12 - A22)(B21 + B22) */
    mat_add(T1, h, A12, lda, A22, lda, h, -1.0);
    mat_add(T2, h, B21, ldb, B22, ldb, h, 1.0);
    strassen_rec(M7, h, T1, h, T2, h, h);

    /* Сборка результата:
     * C11 = M1 + M4 - M5 + M7
     * C12 = M3 + M5
     * C21 = M2 + M4
     * C22 = M1 - M2 + M3 + M6
     */
    for (int i = 0; i < h; i++) {
        double *c11 = C + (size_t)i * ldc;
        double *c12 = c11 + h;
        double *c21 = C + (size_t)(i + h) * ldc;
        double *c22 = c21 + h;
        for (int j = 0; j < h; j++) {
            size_t p = (size_t)i * h + j;
            c11[j] = M1[p] + M4[p] - M5[p] + M7[p];
            c12[j] = M3[p] + M5[p];
            c21[j] = M2[p] + M4[p];
            c22[j] = M1[p] - M2[p] + M3[p] + M6[p];
        }
    }

    ws_top = mark;
}

/* TODO: реализуйте алгоритм Штрассена; результат положите в c. */
static void strassen(void) {
    if ((n & (n - 1)) == 0) {
        /* n — степень двойки: считаем прямо в глобальных массивах. */
        ws_ensure((size_t)4 * n * n + 4096);
        ws_top = 0;
        strassen_rec(&c[0][0], MAXN, &a[0][0], MAXN, &b[0][0], MAXN, n);
        return;
    }

    /* Иначе дополняем матрицы нулями до степени двойки. */
    int m = 1;
    while (m < n) m <<= 1;
    size_t elems = (size_t)m * m;
    double *Ap = (double *)calloc(elems, sizeof(double));
    double *Bp = (double *)calloc(elems, sizeof(double));
    double *Cp = (double *)calloc(elems, sizeof(double));
    if (!Ap || !Bp || !Cp) {
        fprintf(stderr, "strassen: out of memory (padding)\n");
        exit(1);
    }
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++) {
            Ap[(size_t)i * m + j] = a[i][j];
            Bp[(size_t)i * m + j] = b[i][j];
        }
    ws_ensure((size_t)4 * m * m + 4096);
    ws_top = 0;
    strassen_rec(Cp, m, Ap, m, Bp, m, m);
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++)
            c[i][j] = Cp[(size_t)i * m + j];
    free(Ap);
    free(Bp);
    free(Cp);
}

static double maxdiff(void) {
    double d = 0;
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++) {
            double x = fabs(c[i][j] - ref[i][j]);
            if (x > d) d = x;
        }
    return d;
}

int main(void) {
    const int sizes[] = {128, 256, 512, 1024};
    const int nsizes = (int)(sizeof sizes / sizeof sizes[0]);

    printf("n,method,run,seconds,gflops,maxdiff\n");
    for (int s = 0; s < nsizes; s++) {
        n = sizes[s];
        init();
        naive(ref);

        for (int m = 0; m < 2; m++) {
            const char *name = m ? "strassen" : "naive";
            for (int r = 1; r <= RUNS; r++) {
                for (int i = 0; i < n; i++)
                    for (int j = 0; j < n; j++)
                        c[i][j] = 0.0;

                double t0 = now();
                if (m) strassen();
                else   naive(c);
                double t = now() - t0;

                printf("%d,%s,%d,%.6f,%.3f,%.3e\n",
                       n, name, r, t, 2.0 * n * n * n / t / 1e9, maxdiff());
            }
        }
    }
    return 0;
}
