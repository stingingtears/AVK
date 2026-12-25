#include <stdlib.h>

int main(void) {
    volatile void *p = malloc(10);
    return p == NULL;
}
