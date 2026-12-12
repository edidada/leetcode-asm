#include "test_util.h"

int movesToMakeZigzag(int *nums, int n);

int main(void)
{
    int a[3] = {1, 2, 3};
    CHECK_EQ_INT(movesToMakeZigzag(a, 3), 2);

    int b[2] = {9, 6};
    CHECK_EQ_INT(movesToMakeZigzag(b, 2), 0);

    int c[6] = {1, 2, 3, 4, 5, 6};
    CHECK_EQ_INT(movesToMakeZigzag(c, 6), 4);

    int d[1] = {7};
    CHECK_EQ_INT(movesToMakeZigzag(d, 1), 0);

    int e[4] = {2, 1, 3, 4};
    CHECK_EQ_INT(movesToMakeZigzag(e, 4), 2);

    int f[5] = {9, 6, 1, 6, 2};
    CHECK_EQ_INT(movesToMakeZigzag(f, 5), 4);

    int g[3] = {3, 2, 1};
    CHECK_EQ_INT(movesToMakeZigzag(g, 3), 2);
    puts("1144. Decrease Elements To Make Array Zigzag: OK");
    return 0;
}