#include "test_util.h"

int findPairs(int *nums, int numsSize, int k);

int main(void)
{
    {
        int a[] = {3, 1, 4, 1, 5};
        CHECK_EQ_INT(findPairs(a, 5, 2), 2);
    }
    {
        int a[] = {1, 2, 3, 4, 5};
        CHECK_EQ_INT(findPairs(a, 5, 1), 4);
    }
    {
        int a[] = {1, 3, 1, 5, 4};
        CHECK_EQ_INT(findPairs(a, 5, 0), 1);
    }
    {
        int a[] = {1, 1, 1, 1, 1};
        CHECK_EQ_INT(findPairs(a, 5, 0), 1);
    }

    puts("532. K-diff Pairs in an Array: OK");
    return 0;
}