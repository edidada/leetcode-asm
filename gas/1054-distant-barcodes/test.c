#include "test_util.h"

int *rearrangeBarcodes(int *barcodes, int n, int *returnSize);

static void run(int *in, int n)
{
    int src[64];
    for (int i = 0; i < n; ++i)
        src[i] = in[i];
    int sz = 0;
    int *r = rearrangeBarcodes(in, n, &sz);
    CHECK_EQ_INT(sz, n);
    for (int i = 1; i < n; ++i)
        CHECK(r[i] != r[i - 1]);
    for (int v = 0; v < 10001; ++v) {
        int a = 0, b = 0;
        for (int i = 0; i < n; ++i) {
            if (r[i] == v)
                ++a;
            if (src[i] == v)
                ++b;
        }
        CHECK_EQ_INT(a, b);
    }
    free(r);
}

int main(void)
{
    int a[6] = {1, 1, 1, 2, 2, 2};
    run(a, 6);
    int b[8] = {1, 1, 1, 1, 2, 2, 3, 3};
    run(b, 8);
    int c[7] = {1, 2, 3, 4, 5, 6, 7};
    run(c, 7);
    int d[1] = {7};
    run(d, 1);
    puts("1054. Distant Barcodes: OK");
    return 0;
}