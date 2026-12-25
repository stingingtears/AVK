#include <stdio.h>

int elements[10] = {10, 20, 30, 40, 50, 60, 70, 80, 90, 100};

__attribute__((noinline)) int contains(int x) {
    for (int i = 0; i <= 10; i++)
        if (elements[i] == x) return 1;
    return 0;
}

int main(void) {
    printf("%d\n", contains(42));
    return 0;
}
