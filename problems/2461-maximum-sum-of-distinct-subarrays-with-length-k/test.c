#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximumSubarraySum(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 5, 4, 2, 9, 9, 9};
    CHECK_EQ_INT(maximumSubarraySum(a1, 7, 3), 15);

    int a2[] = {4, 4, 4};
    CHECK_EQ_INT(maximumSubarraySum(a2, 3, 3), 0);

    int a3[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maximumSubarraySum(a3, 5, 2), 9);

    int a4[] = {1};
    CHECK_EQ_INT(maximumSubarraySum(a4, 1, 1), 1);

    int a5[] = {9, 9, 9, 1, 2, 3};
    CHECK_EQ_INT(maximumSubarraySum(a5, 6, 3), 12);

    int a6[] = {2, 2, 3, 4, 5};
    CHECK_EQ_INT(maximumSubarraySum(a6, 5, 3), 12);

    int a7[] = {1, 2, 3, 3};
    CHECK_EQ_INT(maximumSubarraySum(a7, 4, 3), 6);

    puts("2461. Maximum Sum of Distinct Subarrays With Length K: OK");
    return 0;
}
