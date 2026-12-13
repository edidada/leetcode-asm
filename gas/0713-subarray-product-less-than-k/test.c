#include "leetcode.h"
#include "test_util.h"

int numSubarrayProductLessThanK(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {10, 5, 2, 6};
    CHECK_EQ_INT(numSubarrayProductLessThanK(a, 4, 100), 8);

    int b[] = {1, 2, 3};
    CHECK_EQ_INT(numSubarrayProductLessThanK(b, 3, 0), 0);

    int c[] = {1, 1, 1};
    CHECK_EQ_INT(numSubarrayProductLessThanK(c, 3, 2), 6);

    int d[] = {57, 44, 92};
    CHECK_EQ_INT(numSubarrayProductLessThanK(d, 3, 60), 2);

    puts("713. Subarray Product Less Than K: OK");
    return 0;
}
