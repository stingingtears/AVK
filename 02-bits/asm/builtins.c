/* Встроенные функции — только для сравнения в отчёте, не решение. */
#include <stdint.h>

uint32_t bi_popcount32(uint32_t x) { return (uint32_t)__builtin_popcount(x); }
uint32_t bi_parity32(uint32_t x) { return (uint32_t)__builtin_parity(x); }
uint32_t bi_clz32(uint32_t x) { return (uint32_t)__builtin_clz(x); }
uint32_t bi_ctz32(uint32_t x) { return (uint32_t)__builtin_ctz(x); }
uint32_t bi_bswap32(uint32_t x) { return (uint32_t)__builtin_bswap32(x); }
uint64_t bi_clzll(uint64_t x) { return (uint64_t)__builtin_clzll(x); }
