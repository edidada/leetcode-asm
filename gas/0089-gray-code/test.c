#include "test_util.h"

int *grayCode(int n, int *returnSize);

int main(void)
{
    int sz = 0;
    int e1[] = {0, 1, 3, 2};
    int *r = grayCode(2, &sz);
    CHECK_EQ_INT(sz, 4);
    CHECK_INT_ARRAY(r, e1, 4);

    int e2[] = {0, 1};
    r = grayCode(1, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_INT_ARRAY(r, e2, 2);

    int e3[] = {0};
    r = grayCode(0, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r, e3, 1);

    int e4[] = {0, 1, 3, 2, 6, 7, 5, 4};
    r = grayCode(3, &sz);
    CHECK_EQ_INT(sz, 8);
    CHECK_INT_ARRAY(r, e4, 8);

    puts("89. Gray Code: OK");
    return 0;
}
