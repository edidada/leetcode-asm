#include "test_util.h"

int *prevPermOpt1(int *arr, int arrSize, int *returnSize);

static void expect(int *arr, int n, const int *exp)
{
    int sz = 0;
    int *r = prevPermOpt1(arr, n, &sz);
    CHECK_EQ_INT(sz, n);
    CHECK_INT_ARRAY(r, exp, n);
    free(r);
}

int main(void)
{
    int a[3] = {3, 2, 1};
    int ea[3] = {3, 1, 2};
    expect(a, 3, ea);
    int b[3] = {1, 1, 5};
    int eb[3] = {1, 1, 5};
    expect(b, 3, eb);
    int c[5] = {1, 9, 4, 6, 7};
    int ec[5] = {1, 7, 4, 6, 9};
    expect(c, 5, ec);
    int d[4] = {3, 1, 1, 3};
    int ed[4] = {1, 3, 1, 3};
    expect(d, 4, ed);
    int e[4] = {2, 2, 2, 2};
    int ee[4] = {2, 2, 2, 2};
    expect(e, 4, ee);
    puts("1053. Previous Permutation With One Swap: OK");
    return 0;
}