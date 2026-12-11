#include "test_util.h"

long long minOperationsToMakeMedianK(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {2, 5, 6, 8, 5};
    CHECK_EQ_INT(minOperationsToMakeMedianK(a1, 5, 4), 2);

    int a2[] = {2, 5, 6, 8, 5};
    CHECK_EQ_INT(minOperationsToMakeMedianK(a2, 5, 7), 3);

    int a3[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(minOperationsToMakeMedianK(a3, 5, 3), 0);

    int a4[] = {1, 1, 1};
    CHECK_EQ_INT(minOperationsToMakeMedianK(a4, 3, 2), 2);

    int a5[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minOperationsToMakeMedianK(a5, 4, 1), 3);

    puts("3107. Minimum Operations to Make Median of Array Equal to K: OK");
    return 0;
}
