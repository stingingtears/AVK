#include <stddef.h>
#include <stdio.h>

__attribute__((noinline)) size_t h(size_t x) {
    return x << 64;
}

int main(void) {
    volatile size_t x = 1;
    printf("%zu\n", h((size_t)x));
    return 0;
}
