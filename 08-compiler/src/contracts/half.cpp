#include <cstdio>

int half_assume(int x) {
    [[assume(x >= 0)]];
    return x / 2;
}

int half_plain(int x) {
    return x / 2;
}

int main() {
    volatile int x = -1;
    std::printf("assume=%d plain=%d\n", half_assume((int)x), half_plain((int)x));
    return 0;
}
