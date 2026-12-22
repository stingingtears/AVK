#include <stdint.h>
#include <stdio.h>
#include <string.h>

__attribute__((noinline))
float mul_add(float a, float b, float c) {
    return a * b + c;
}

int main(void) {
    volatile float av = 1.0f + 0x1p-23f;  /* 1 + 2^-23 */
    volatile float bv = 1.0f - 0x1p-23f;  /* 1 - 2^-23 */
    volatile float cv = -1.0f;
    float r = mul_add(av, bv, cv);
    uint32_t u;
    memcpy(&u, &r, sizeof u);
    printf("a=%.9g b=%.9g c=%.9g\n", (double)av, (double)bv, (double)cv);
    printf("result=%.17g hex=0x%08x\n", (double)r, u);
    printf("expected_exact=-2^-46=%.17g\n", (double)-0x1p-46f);
    return 0;
}
