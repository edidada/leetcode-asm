#include "leetcode.h"
#include "test_util.h"

int numSubarrayBoundedMax(int *nums, int numsSize, int left, int right);

int main(void)
{
    int a1[] = {2, 1, 4, 3};
    CHECK_EQ_INT(numSubarrayBoundedMax(a1, 4, 2, 3), 3);

    int a2[] = {2, 9, 2, 5, 6};
    CHECK_EQ_INT(numSubarrayBoundedMax(a2, 5, 2, 8), 7);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(numSubarrayBoundedMax(a3, 3, 1, 1), 6);

    puts("795. Number of Subarrays with Bounded Max: OK");
    return 0;
}