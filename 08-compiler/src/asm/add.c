#include <stdint.h>
#include <stdio.h>

long long add_normal(long long a, long long b) {
    return a + b;
}

long long add_asm(long long a, long long b) {
    long long r = a;
    __asm__("addq %1, %0" : "+r"(r) : "r"(b));
    return r;
}

int main(void) {
    static const long long pairs[][2] = {
        {2, 3}, {7, -9}, {-5, -8}, {1234567890123LL, -987654321098LL},
        {0x123456789abcdef0LL, 0x1111111111111111LL}
    };
    int bad = 0;
    for (size_t i = 0; i < sizeof pairs / sizeof pairs[0]; i++) {
        long long a = pairs[i][0], b = pairs[i][1];
        long long x = add_normal(a, b), y = add_asm(a, b);
        printf("%lld + %lld = %lld / %lld%s\n", a, b, x, y, x == y ? "" : " MISMATCH");
        if (x != y) bad = 1;
    }
    return bad;
}
