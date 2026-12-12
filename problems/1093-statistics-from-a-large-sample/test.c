#include <math.h>
#include "test_util.h"

double *sampleStats(int *count, int countSize, int *returnSize);

static void chk(int *c, int n, const double *exp)
{
    int sz = 0;
    double *r = sampleStats(c, n, &sz);
    CHECK_EQ_INT(sz, 5);
    for (int i = 0; i < 5; ++i)
        CHECK(fabs(r[i] - exp[i]) < 1e-5);
    free(r);
}

int main(void)
{
    int a[256] = {0};
    a[1] = 1;
    a[2] = 1;
    a[3] = 1;
    a[4] = 1;
    a[5] = 1;
    double e1[5] = {1.0, 5.0, 3.0, 3.0, 1.0};
    chk(a, 256, e1);

    int b[256] = {0};
    b[0] = 2;
    b[255] = 3;
    double e2[5] = {0.0, 255.0, 153.0, 255.0, 255.0};
    chk(b, 256, e2);

    int c[256] = {0};
    c[10] = 4;
    c[20] = 4;
    double e3[5] = {10.0, 20.0, 15.0, 15.0, 10.0};
    chk(c, 256, e3);

    int d[256] = {0};
    d[7] = 3;
    double e4[5] = {7.0, 7.0, 7.0, 7.0, 7.0};
    chk(d, 256, e4);
    puts("1093. Statistics from a Large Sample: OK");
    return 0;
}