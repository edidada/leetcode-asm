#include <stdbool.h>
#include "test_util.h"

int countMajoritySubarrays(int *nums, int numsSize, int target);

int main(void)
{
    int a[] = {1, 2, 2, 3};
    CHECK_EQ_INT(countMajoritySubarrays(a, 4, 2), 5);
    int b[] = {1, 1, 1, 1};
    CHECK_EQ_INT(countMajoritySubarrays(b, 4, 1), 10);
    int c[] = {1, 2, 3};
    CHECK_EQ_INT(countMajoritySubarrays(c, 3, 4), 0);
    int d[] = {2};
    CHECK_EQ_INT(countMajoritySubarrays(d, 1, 2), 1);
    int e[] = {3, 3, 1};
    CHECK_EQ_INT(countMajoritySubarrays(e, 3, 3), 4);

    puts("3737. Count Subarrays With Majority Element I: OK");
    return 0;
}
