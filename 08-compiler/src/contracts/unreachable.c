#include <stdio.h>

__attribute__((noinline)) int classify_ub(int x) {
    switch (x) {
    case 0: return 10;
    case 1: return 20;
    case 2: return 30;
    default: __builtin_unreachable();
    }
}

__attribute__((noinline)) int classify_safe(int x) {
    switch (x) {
    case 0: return 10;
    case 1: return 20;
    case 2: return 30;
    default: return -1;
    }
}

int main(void) {
    volatile int v = 5;
    printf("ub=%d safe=%d\n", classify_ub((int)v), classify_safe((int)v));
    return 0;
}
