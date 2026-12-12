#include "test_util.h"

long long beautifulSubarrays(int *nums, int numsSize);

int main(void)
{
    int a1[] = {4, 3, 1, 2, 4};
    CHECK_EQ_INT(beautifulSubarrays(a1, 5), 2);

    int a2[] = {1, 10, 4};
    CHECK_EQ_INT(beautifulSubarrays(a2, 3), 0);

    int a3[] = {0};
    CHECK_EQ_INT(beautifulSubarrays(a3, 1), 1);

    int a4[] = {1, 1, 1, 1};
    CHECK_EQ_INT(beautifulSubarrays(a4, 4), 4);

    puts("2588. Count the Number of Beautiful Subarrays: OK");
    return 0;
}
