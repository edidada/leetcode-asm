#include "test_util.h"

int findTargetSumWays(int *nums, int numsSize, int target);

int main(void)
{
    {
        int a[] = {1, 1, 1, 1, 1};
        CHECK_EQ_INT(findTargetSumWays(a, 5, 3), 5);
    }
    {
        int a[] = {1};
        CHECK_EQ_INT(findTargetSumWays(a, 1, 1), 1);
    }
    {
        int a[] = {1};
        CHECK_EQ_INT(findTargetSumWays(a, 1, 2), 0);
    }
    {
        int a[] = {0, 0, 0, 0, 1};
        CHECK_EQ_INT(findTargetSumWays(a, 5, 1), 16);
    }

    puts("494. Target Sum: OK");
    return 0;
}