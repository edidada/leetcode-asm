#include "test_util.h"

int countMajoritySubarrays(int *nums, int numsSize, int target);

int main(void)
{
    int a1[] = {1, 2, 2, 3};
    CHECK_EQ_INT(countMajoritySubarrays(a1, 4, 2), 5);

    int a2[] = {1, 1, 1, 1};
    CHECK_EQ_INT(countMajoritySubarrays(a2, 4, 1), 10);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(countMajoritySubarrays(a3, 3, 4), 0);

    puts("3737. Count Subarrays With Majority Element I: OK");
    return 0;
}
