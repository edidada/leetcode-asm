#include "leetcode.h"
#include "test_util.h"

int minSubArrayLen(int target, int *nums, int numsSize);

int main(void)
{
    int a[] = {2, 3, 1, 2, 4, 3};
    CHECK_EQ_INT(minSubArrayLen(7, a, 6), 2);

    int b[] = {1, 4, 4};
    CHECK_EQ_INT(minSubArrayLen(4, b, 3), 1);

    int c[] = {1, 1, 1, 1, 1, 1, 1, 1};
    CHECK_EQ_INT(minSubArrayLen(11, c, 8), 0);

    int d[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(minSubArrayLen(15, d, 5), 5);

    puts("209. Minimum Size Subarray Sum: OK");
    return 0;
}
