#include <stdio.h>

__attribute__((noinline)) int g(int x) {
    return x << 8;
}

int main(void) {
    volatile int x = -1;
    printf("%d\n", g((int)x));
    return 0;
}
