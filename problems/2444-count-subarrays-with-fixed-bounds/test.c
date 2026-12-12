#include "test_util.h"

long long countSubarrays(int *nums, int numsSize, int minK, int maxK);

int main(void)
{
    int a1[] = {1, 3, 5, 2, 7, 5};
    CHECK_EQ_INT(countSubarrays(a1, 6, 1, 5), 2);

    int a2[] = {1, 1, 1, 1};
    CHECK_EQ_INT(countSubarrays(a2, 4, 1, 1), 10);

    int a3[] = {2, 3, 2};
    CHECK_EQ_INT(countSubarrays(a3, 3, 2, 3), 3);

    puts("2444. Count Subarrays With Fixed Bounds: OK");
    return 0;
}
