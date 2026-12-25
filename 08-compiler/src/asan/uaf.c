#include <stdio.h>
#include <stdlib.h>

int main(void) {
    volatile int *p = malloc(sizeof *p);
    if (!p) return 1;
    *p = 42;
    free((void *)p);
    printf("%d\n", p[0]);
    return 0;
}
