#include <stddef.h>
#include <stdio.h>

void add3(int *dst, const int *a, const int *b, size_t n) {
    for (size_t i = 0; i < n; i++)
        dst[i] = a[i] + b[i];
}

void add3_restrict(int *restrict dst, const int *restrict a, const int *restrict b, size_t n) {
    for (size_t i = 0; i < n; i++)
        dst[i] = a[i] + b[i];
}

void copy2(int *dst, const int *src, size_t n) {
    for (size_t i = 0; i < n; i++)
        dst[i] = src[i] * 2;
}

void copy2_restrict(int *restrict dst, const int *restrict src, size_t n) {
    for (size_t i = 0; i < n; i++)
        dst[i] = src[i] * 2;
}

#ifdef OVERLAP_MAIN
int main(void) {
    int a[12], b[12], c[12];
    for (int i = 0; i < 12; i++) {
        a[i] = i + 1;
        b[i] = 100 - i;
    }
    add3(c, a, b, 12);
    int sum = 0;
    for (int i = 0; i < 12; i++) sum += c[i];

    int a1[12], a2[12];
    for (int i = 0; i < 12; i++) a1[i] = a2[i] = i + 1;
    copy2(a1 + 1, a1, 11);
    copy2_restrict(a2 + 1, a2, 11);

    printf("add=%d\ncopy:    ", sum);
    for (int i = 0; i < 12; i++) printf(" %d", a1[i]);
    printf("\nrestrict:");
    for (int i = 0; i < 12; i++) printf(" %d", a2[i]);
    printf("\n");
    return 0;
}
#endif
