#include "test_util.h"

int findMaxConsecutiveOnes(int *nums, int numsSize);

int main(void)
{
    {
        int a[] = {1, 1, 0, 1, 1, 1};
        CHECK_EQ_INT(findMaxConsecutiveOnes(a, 6), 3);
    }
    {
        int a[] = {1, 0, 1, 1, 0, 1};
        CHECK_EQ_INT(findMaxConsecutiveOnes(a, 6), 2);
    }
    {
        int a[] = {0, 0, 0};
        CHECK_EQ_INT(findMaxConsecutiveOnes(a, 3), 0);
    }
    {
        int a[] = {1};
        CHECK_EQ_INT(findMaxConsecutiveOnes(a, 1), 1);
    }

    puts("485. Max Consecutive Ones: OK");
    return 0;
}