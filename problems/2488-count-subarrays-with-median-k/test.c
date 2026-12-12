#include "test_util.h"

int countSubarrays(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {3, 2, 1, 4, 5};
    CHECK_EQ_INT(countSubarrays(a1, 5, 4), 3);

    int a2[] = {2, 3, 1};
    CHECK_EQ_INT(countSubarrays(a2, 3, 3), 1);

    int a3[] = {1};
    CHECK_EQ_INT(countSubarrays(a3, 1, 1), 1);

    int a4[] = {5, 2, 1, 4, 3};
    CHECK_EQ_INT(countSubarrays(a4, 5, 3), 4);

    puts("2488. Count Subarrays With Median K: OK");
    return 0;
}
