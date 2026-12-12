#include "test_util.h"

long long countSubarrays(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 3, 2, 3, 3};
    CHECK_EQ_INT(countSubarrays(a1, 5, 2), 6);

    int a2[] = {1, 4, 2, 1};
    CHECK_EQ_INT(countSubarrays(a2, 4, 3), 0);

    int a3[] = {1, 2};
    CHECK_EQ_INT(countSubarrays(a3, 2, 1), 2);

    int a4[] = {2, 2, 2};
    CHECK_EQ_INT(countSubarrays(a4, 3, 2), 3);

    puts("2962. Count Subarrays Where Max Element Appears at Least K Times: OK");
    return 0;
}
