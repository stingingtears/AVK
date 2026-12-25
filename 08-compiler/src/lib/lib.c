#include <stdlib.h>

int *make_list(int n) {
    int *p = malloc((size_t)n * sizeof *p);
    if (!p) return NULL;
    for (int i = 0; i <= n; i++)
        p[i] = i;
    return p;
}
