#include <stdio.h>

int main(int argc, char **argv) {
    (void)argv;
    volatile int local[100];
    local[0] = argc;
    int v = local[argc + 100];
    printf("%d\n", v);
    return 0;
}
