/* Части C1 и C2: операции, деление на 7 и обмен трёх переменных. */

unsigned f_and(unsigned x) { return x & 0xff; }
unsigned f_or(unsigned x) { return x | 1; }
unsigned f_shl(unsigned x) { return x << 3; }
int f_sar(int x) { return x >> 3; }
unsigned f_shr(unsigned x) { return x >> 3; }
unsigned f_xor(unsigned x) { return x ^ (x >> 16); }

/* варианты, на которых видно сами and и shl */
unsigned f_and12(unsigned x) { return x & 0xfffu; }
unsigned f_shl8(unsigned x) { return x << 8; }
unsigned f_shlv(unsigned x, int n) { return x << n; }

int d7(int x) { return x / 7; }
int m7(int x) { return x % 7; }
int dv(int x, int d) { return x / d; }
int mv(int x, int d) { return x % d; }

void swap3_xor(int *a, int *b, int *c) {
    int x = *a, y = *b, z = *c;
    x ^= y; y ^= x; x ^= y;
    y ^= z; z ^= y; y ^= z;
    *a = x; *b = y; *c = z;
}

void swap3_add(int *a, int *b, int *c) {
    unsigned x = (unsigned)*a, y = (unsigned)*b, z = (unsigned)*c;
    x += y; y = x - y; x -= y;
    y += z; z = y - z; y -= z;
    *a = (int)x; *b = (int)y; *c = (int)z;
}

void swap3_tmp(int *a, int *b, int *c) {
    int x = *a, y = *b, z = *c;
    int t = x;
    x = y;
    y = z;
    z = t;
    *a = x; *b = y; *c = z;
}
