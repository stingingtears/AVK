#include <stdio.h>

__attribute__((noinline)) int *bad(void) {
    int x = 42;
    return &x;
}

int main(void) {
    int *p = bad();
    printf("%d\n", *p);
    return 0;
}
