#include "test_util.h"

int minIncrementForUnique(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 2, 2};
    CHECK_EQ_INT(minIncrementForUnique(a, 3), 1);
    int b[] = {3, 2, 1, 2, 1, 7};
    CHECK_EQ_INT(minIncrementForUnique(b, 6), 6);
    int c[] = {1, 1, 1, 1};
    CHECK_EQ_INT(minIncrementForUnique(c, 4), 6);
    puts("945. Minimum Increment to Make Array Unique: OK");
    return 0;
}