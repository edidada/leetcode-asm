#include "test_util.h"

int findMaxConsecutiveOnesII(int *nums, int numsSize);

int main(void)
{
    {
        int a[] = {1, 0, 1, 1, 0};
        CHECK_EQ_INT(findMaxConsecutiveOnesII(a, 5), 4);
    }
    {
        int a[] = {1, 0, 1, 1, 0, 1};
        CHECK_EQ_INT(findMaxConsecutiveOnesII(a, 6), 4);
    }
    {
        int a[] = {0, 0, 0};
        CHECK_EQ_INT(findMaxConsecutiveOnesII(a, 3), 1);
    }
    {
        int a[] = {1, 1, 1};
        CHECK_EQ_INT(findMaxConsecutiveOnesII(a, 3), 3);
    }

    puts("487. Max Consecutive Ones II: OK");
    return 0;
}