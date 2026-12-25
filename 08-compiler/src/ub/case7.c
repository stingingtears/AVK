#include <stdio.h>

__attribute__((noinline)) int uninit_value(void) {
    int x;
    return x;
}

int main(void) {
    printf("%d\n", uninit_value());
    return 0;
}
