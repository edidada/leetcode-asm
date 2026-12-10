#include "test_util.h"

int *majorityElement2(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int sz = 0;
    int a[] = {3, 2, 3};
    int e1[] = {3};
    int *r = majorityElement2(a, 3, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r, e1, 1);

    int b[] = {1, 1, 1, 3, 3, 2, 2, 2};
    int e2[] = {1, 2};
    r = majorityElement2(b, 8, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_INT_ARRAY(r, e2, 2);

    int c[] = {1};
    int e3[] = {1};
    r = majorityElement2(c, 1, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r, e3, 1);

    int d[] = {1, 2, 3, 4};
    r = majorityElement2(d, 4, &sz);
    CHECK_EQ_INT(sz, 0);

    puts("229. Majority Element II: OK");
    return 0;
}
