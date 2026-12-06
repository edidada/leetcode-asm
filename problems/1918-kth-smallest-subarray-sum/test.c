#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int kthSmallestSubarraySum(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {2, 1, 3};
    CHECK_EQ_INT(kthSmallestSubarraySum(a1, 3, 4), 3);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(kthSmallestSubarraySum(a2, 4, 1), 1);
    CHECK_EQ_INT(kthSmallestSubarraySum(a2, 4, 5), 4);
    CHECK_EQ_INT(kthSmallestSubarraySum(a2, 4, 10), 10);

    int a3[] = {5};
    CHECK_EQ_INT(kthSmallestSubarraySum(a3, 1, 1), 5);

    int a4[] = {3, 3, 3};
    CHECK_EQ_INT(kthSmallestSubarraySum(a4, 3, 3), 3);
    CHECK_EQ_INT(kthSmallestSubarraySum(a4, 3, 6), 9);

    int a5[] = {1, 1, 1, 1};
    CHECK_EQ_INT(kthSmallestSubarraySum(a5, 4, 10), 4);

    puts("1918. Kth Smallest Subarray Sum: OK");
    return 0;
}
