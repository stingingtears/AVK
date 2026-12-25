#include <stdio.h>
#include <stdlib.h>

int *make_list(int n);

int main(void) {
    int *p = make_list(4);
    if (!p) return 1;
    printf("%d\n", p[3]);
    free(p);
    return 0;
}
