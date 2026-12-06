#include "test_util.h"

int *productExceptSelf(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    int size = 0;
    int e1[] = {24, 12, 8, 6};
    int *r = productExceptSelf(a1, 4, &size);
    CHECK_EQ_INT(size, 4);
    CHECK_INT_ARRAY(r, e1, 4);

    int a2[] = {-1, 1, 0, -3, 3};
    int e2[] = {0, 0, 9, 0, 0};
    r = productExceptSelf(a2, 5, &size);
    CHECK_EQ_INT(size, 5);
    CHECK_INT_ARRAY(r, e2, 5);

    int a3[] = {2, 3};
    int e3[] = {3, 2};
    r = productExceptSelf(a3, 2, &size);
    CHECK_INT_ARRAY(r, e3, 2);

    puts("238. Product of Array Except Self: OK");
    return 0;
}
