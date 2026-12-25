#include <stdio.h>

int a[100];

int main(int argc, char **argv) {
    (void)argv;
    a[0] = argc;
    printf("%d\n", a[argc + 100]);
    return 0;
}
