#include "test_util.h"

int combinationSum4(int *nums, int numsSize, int target);

int main(void)
{
    {
        int a[] = {1, 2, 3};
        CHECK_EQ_INT(combinationSum4(a, 3, 4), 7);
    }
    {
        int a[] = {9};
        CHECK_EQ_INT(combinationSum4(a, 1, 3), 0);
    }
    {
        int a[] = {1};
        CHECK_EQ_INT(combinationSum4(a, 1, 10), 1);
    }
    {
        int a[] = {2, 1};
        CHECK_EQ_INT(combinationSum4(a, 2, 3), 3);
    }
    puts("377. Combination Sum IV: OK");
    return 0;
}