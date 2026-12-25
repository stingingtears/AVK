#include <stdio.h>

__attribute__((noinline)) int deref_then_check(int *p) {
    int v = *p;
    if (p == NULL) return -1;
    return v;
}

int main(void) {
    volatile int *p = NULL;
    printf("%d\n", deref_then_check((int *)p));
    return 0;
}
