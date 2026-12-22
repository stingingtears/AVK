#ifndef BITS_FUNCS_H
#define BITS_FUNCS_H

#include <limits.h>
#include <stdint.h>

/* ---- девять функций: реализации ---- */

uint32_t bswap32(uint32_t x) {
    return ((x & 0x000000FFu) << 24) | ((x & 0x0000FF00u) << 8) |
           ((x & 0x00FF0000u) >> 8) | ((x & 0xFF000000u) >> 24);
}

int is_pow2(uint64_t x) {
    return (x != 0) & ((x & (x - 1)) == 0);
}

uint32_t parity32(uint32_t x) {
    x ^= x >> 16;
    x ^= x >> 8;
    x ^= x >> 4;
    return (0x6996u >> (x & 0xFu)) & 1u;
}

uint32_t popcount32(uint32_t x) {
    x = x - ((x >> 1) & 0x55555555u);
    x = (x & 0x33333333u) + ((x >> 2) & 0x33333333u);
    x = (x + (x >> 4)) & 0x0F0F0F0Fu;
    return (x * 0x01010101u) >> 24;
}

static const uint8_t de_bruijn[32] = {
    0,  1,  28, 2,  29, 14, 24, 3,  30, 22, 20, 15, 25, 17, 4,  8,
    31, 27, 13, 23, 21, 19, 16, 7,  26, 12, 18, 6,  11, 5,  10, 9
};

uint32_t ctz32(uint32_t x) { /* x != 0 */
    return de_bruijn[((x & (0u - x)) * 0x077CB531u) >> 27];
}

uint32_t clz32(uint32_t x) { /* x != 0 */
    uint32_t n = 0, t;
    t = (x < 0x10000u);     n |= t << 4; x <<= t << 4;
    t = (x < 0x1000000u);   n |= t << 3; x <<= t << 3;
    t = (x < 0x10000000u);  n |= t << 2; x <<= t << 2;
    t = (x < 0x40000000u);  n |= t << 1; x <<= t << 1;
    n |= (x < 0x80000000u);
    return n;
}

uint64_t next_pow2(uint64_t x) { /* x <= 2^63 */
    x -= (x != 0);
    x |= x >> 1;
    x |= x >> 2;
    x |= x >> 4;
    x |= x >> 8;
    x |= x >> 16;
    x |= x >> 32;
    return x + 1;
}

int64_t sign_extend(uint64_t x, unsigned b) { /* 1 <= b <= 64 */
    unsigned sh = 64u - b;
    return (int64_t)(x << sh) >> sh;
}

int32_t sat_add32(int32_t a, int32_t b) {
    int64_t s = (int64_t)a + (int64_t)b;
    int64_t m;

    m = -(int64_t)(s > INT32_MAX);
    s = (s & ~m) | ((int64_t)INT32_MAX & m);
    m = -(int64_t)(s < INT32_MIN);
    s = (s & ~m) | ((int64_t)INT32_MIN & m);
    return (int32_t)s;
}

/* ---- ветвящиеся версии для сравнения в ассемблере ---- */

int is_pow2_branchy(uint64_t x) {
    if (x == 0) return 0;
    while (x > 1) {
        if (x & 1) return 0;
        x >>= 1;
    }
    return 1;
}

int32_t sat_add32_branchy(int32_t a, int32_t b) {
    long long s = (long long)a + b;
    if (s > INT32_MAX) return INT32_MAX;
    if (s < INT32_MIN) return INT32_MIN;
    return (int32_t)s;
}

#endif
