#include "test_util.h"

int *slidingWindowMaximum(int *nums, int n, int k, int *returnSize);

int main(void)
{
    int sz = 0;
    int a[] = {1, 3, -1, -3, 5, 3, 6, 7};
    int e1[] = {3, 3, 5, 5, 6, 7};
    int *r = slidingWindowMaximum(a, 8, 3, &sz);
    CHECK_EQ_INT(sz, 6);
    CHECK_INT_ARRAY(r, e1, 6);

    int b[] = {1};
    int e2[] = {1};
    r = slidingWindowMaximum(b, 1, 1, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r, e2, 1);

    int c[] = {1, -1};
    int e3[] = {1, -1};
    r = slidingWindowMaximum(c, 2, 1, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_INT_ARRAY(r, e3, 2);

    int d[] = {9, 8, 7, 6};
    int e4[] = {9, 8, 7};
    r = slidingWindowMaximum(d, 4, 2, &sz);
    CHECK_EQ_INT(sz, 3);
    CHECK_INT_ARRAY(r, e4, 3);

    puts("239. Sliding Window Maximum: OK");
    return 0;
}
