#include <stdint.h>
#include <stdio.h>

__attribute__((noinline)) int load_aligned(const int *p) {
    p = __builtin_assume_aligned(p, 32);
    return p[0] + p[7];
}

int main(void) {
    unsigned char buf[64] __attribute__((aligned(32)));
    for (int i = 0; i < 64; i++) buf[i] = (unsigned char)(i * 3 + 1);
    const int *q = (const int *)(buf + 1);
    printf("%d\n", load_aligned(q));
    return 0;
}
