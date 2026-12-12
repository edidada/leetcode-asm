#include "test_util.h"

int *numMovesStonesII(int *stones, int stonesSize, int *returnSize);

static void expect(int *stones, int n, int e0, int e1)
{
    int sz = 0;
    int *r = numMovesStonesII(stones, n, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_EQ_INT(r[0], e0);
    CHECK_EQ_INT(r[1], e1);
    free(r);
}

int main(void)
{
    int a[3] = {7, 4, 9};
    expect(a, 3, 1, 2);
    int b[5] = {6, 5, 4, 3, 10};
    expect(b, 5, 1, 3);
    int c[5] = {100, 101, 104, 102, 103};
    expect(c, 5, 0, 0);
    int d[3] = {1, 2, 3};
    expect(d, 3, 0, 0);
    int e[4] = {1, 2, 4, 5};
    expect(e, 4, 1, 1);
    puts("1040. Moving Stones Until Consecutive II: OK");
    return 0;
}