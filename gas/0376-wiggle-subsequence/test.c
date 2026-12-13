#include "test_util.h"

int wiggleMaxLength(int *nums, int numsSize);

int main(void)
{
    {
        int a[] = {1, 7, 4, 9, 2, 5};
        CHECK_EQ_INT(wiggleMaxLength(a, 6), 6);
    }
    {
        int a[] = {1, 17, 5, 10, 13, 15, 10, 5, 16, 8};
        CHECK_EQ_INT(wiggleMaxLength(a, 10), 7);
    }
    {
        int a[] = {1, 2, 3, 4, 5};
        CHECK_EQ_INT(wiggleMaxLength(a, 5), 2);
    }
    {
        int a[] = {3, 3, 3, 2, 5};
        CHECK_EQ_INT(wiggleMaxLength(a, 5), 3);
    }
    puts("376. Wiggle Subsequence: OK");
    return 0;
}