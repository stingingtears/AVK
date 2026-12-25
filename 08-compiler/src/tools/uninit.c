#include <stdio.h>

int main(int argc, char **argv) {
    (void)argv;
    int a[2];
    if (a[argc != 1])
        puts("uninitialized");
    return 0;
}
