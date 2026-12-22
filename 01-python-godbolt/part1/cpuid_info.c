/* Часть 1: точные сведения о кэшах, частоте и наборе инструкций через CPUID.
 * Сборка: gcc -O2 cpuid_info.c -o cpuid_info
 */
#include <cpuid.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

static void print_brand(void) {
    unsigned int r[4];
    char brand[49] = {0};
    for (unsigned int i = 0; i < 3; i++) {
        __cpuid(0x80000002u + i, r[0], r[1], r[2], r[3]);
        memcpy(brand + 16 * i, r, 16);
    }
    printf("Brand: %s\n", brand);
}

static void print_caches(void) {
    printf("\nDeterministic cache parameters (CPUID leaf 4):\n");
    printf("level type  size        line ways sets  partitions\n");
    for (unsigned int sub = 0; sub < 16; sub++) {
        unsigned int eax, ebx, ecx, edx;
        __cpuid_count(4, sub, eax, ebx, ecx, edx);
        unsigned int type = eax & 0x1f;
        if (type == 0) break;
        unsigned int level = (eax >> 5) & 0x7;
        unsigned long long line = (ebx & 0xfff) + 1;
        unsigned long long parts = ((ebx >> 12) & 0x3ff) + 1;
        unsigned long long ways = ((ebx >> 22) & 0x3ff) + 1;
        unsigned long long sets = (unsigned long long)ecx + 1;
        unsigned long long size = line * parts * ways * sets;
        const char *tname = type == 1 ? "data" : type == 2 ? "inst" : type == 3 ? "uni" : "?";
        printf("L%-3u  %-4s %8llu KB %4llu %4llu %6llu %5llu\n",
               level, tname, size / 1024, line, ways, sets, parts);
    }
}

static void print_features(void) {
    unsigned int a, b, c, d;
    __cpuid(1, a, b, c, d);
    printf("\nMax base frequency (CPUID 0x16): ");
    if (__get_cpuid(0x16, &a, &b, &c, &d)) {
        printf("%u MHz (base), %u MHz (max turbo)\n", a & 0xffff, b & 0xffff);
    } else {
        printf("leaf not supported\n");
    }
    __cpuid_count(7, 0, a, b, c, d);
    printf("AVX2: %s\n", (b & (1u << 5)) ? "yes" : "no");
    printf("AVX-512F: %s\n", (b & (1u << 16)) ? "yes" : "no");
    printf("FMA: %s\n", (__get_cpuid(1, &a, &b, &c, &d) && (c & (1u << 12))) ? "yes" : "no");
    printf("SSE2: %s\n", (d & (1u << 26)) ? "yes" : "no");
}

int main(void) {
    print_brand();
    print_caches();
    print_features();
    return 0;
}
