#include <limits.h>
#include <stdio.h>

__attribute__((noinline)) int f(int x) {
    return x + 1 > x;
}

int main(void) {
    volatile int x = INT_MAX;
    printf("%d\n", f((int)x));
    return 0;
}
