#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxAbsoluteSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, -3, 2, 3, -4};
    CHECK_EQ_INT(maxAbsoluteSum(a1, 5), 5);

    int a2[] = {2, -5, 1, -4, 3, -2};
    CHECK_EQ_INT(maxAbsoluteSum(a2, 6), 8);

    int a3[] = {0};
    CHECK_EQ_INT(maxAbsoluteSum(a3, 1), 0);

    int a4[] = {-1};
    CHECK_EQ_INT(maxAbsoluteSum(a4, 1), 1);

    int a5[] = {-2, -3, -1};
    CHECK_EQ_INT(maxAbsoluteSum(a5, 3), 6);

    int a6[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maxAbsoluteSum(a6, 4), 10);

    puts("1749. Maximum Absolute Sum of Any Subarray: OK");
    return 0;
}
