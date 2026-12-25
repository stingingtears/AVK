#include <stdint.h>
#include <stdio.h>

static inline uint64_t rdtsc_plain(void) {
    unsigned lo, hi;
    __asm__("rdtsc" : "=a"(lo), "=d"(hi));
    return ((uint64_t)hi << 32) | lo;
}

static inline uint64_t rdtsc_volatile(void) {
    unsigned lo, hi;
    __asm__ volatile("rdtsc" : "=a"(lo), "=d"(hi));
    return ((uint64_t)hi << 32) | lo;
}

static inline uint64_t rdtsc_memory(void) {
    unsigned lo, hi;
    __asm__ volatile("rdtsc" : "=a"(lo), "=d"(hi) : : "memory");
    return ((uint64_t)hi << 32) | lo;
}

__attribute__((noinline)) uint64_t delta_plain(void) {
    uint64_t a = rdtsc_plain();
    uint64_t b = rdtsc_plain();
    return b - a;
}

__attribute__((noinline)) uint64_t delta_volatile(void) {
    uint64_t a = rdtsc_volatile();
    uint64_t b = rdtsc_volatile();
    return b - a;
}

__attribute__((noinline)) uint64_t delta_memory(void) {
    uint64_t a = rdtsc_memory();
    uint64_t b = rdtsc_memory();
    return b - a;
}

int main(void) {
    for (int i = 0; i < 3; i++)
        printf("plain=%llu volatile=%llu memory=%llu\n",
               (unsigned long long)delta_plain(),
               (unsigned long long)delta_volatile(),
               (unsigned long long)delta_memory());
    return 0;
}
