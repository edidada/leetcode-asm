#include "test_util.h"

int arrayPairSum(int *nums, int numsSize);

int main(void)
{
    {
        int a[] = {1, 4, 3, 2};
        CHECK_EQ_INT(arrayPairSum(a, 4), 4);
    }
    {
        int a[] = {6, 2, 6, 5, 1, 2};
        CHECK_EQ_INT(arrayPairSum(a, 6), 9);
    }
    {
        int a[] = {-1, -2};
        CHECK_EQ_INT(arrayPairSum(a, 2), -2);
    }

    puts("561. Array Partition: OK");
    return 0;
}