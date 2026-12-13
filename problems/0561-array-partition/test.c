#include "leetcode.h"
#include "test_util.h"

int arrayPairSum(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 4, 3, 2};
    CHECK_EQ_INT(arrayPairSum(a, 4), 4);

    int b[] = {6, 2, 6, 5, 1, 2};
    CHECK_EQ_INT(arrayPairSum(b, 6), 9);

    int c[] = {1, 1};
    CHECK_EQ_INT(arrayPairSum(c, 2), 1);

    puts("561. Array Partition: OK");
    return 0;
}
