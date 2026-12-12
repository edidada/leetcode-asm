#include "test_util.h"

long long countMajoritySubarrays(int *nums, int numsSize, int target);

int main(void)
{
    int a1[] = {1, 2, 2, 3};
    CHECK_EQ_INT(countMajoritySubarrays(a1, 4, 2), 5);

    int a2[] = {1, 1, 1, 1};
    CHECK_EQ_INT(countMajoritySubarrays(a2, 4, 1), 10);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(countMajoritySubarrays(a3, 3, 4), 0);

    int a4[] = {2, 1, 2};
    CHECK_EQ_INT(countMajoritySubarrays(a4, 3, 2), 3);

    puts("3739. Count Subarrays With Majority Element II: OK");
    return 0;
}
