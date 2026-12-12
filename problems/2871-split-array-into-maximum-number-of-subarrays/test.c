#include "test_util.h"

int maxSubarrays(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 0, 2, 0, 1, 2};
    CHECK_EQ_INT(maxSubarrays(a1, 6), 3);

    int a2[] = {5, 7, 1, 3};
    CHECK_EQ_INT(maxSubarrays(a2, 4), 1);

    int a3[] = {0};
    CHECK_EQ_INT(maxSubarrays(a3, 1), 1);

    int a4[] = {1, 1};
    CHECK_EQ_INT(maxSubarrays(a4, 2), 1);

    int a5[] = {1, 0};
    CHECK_EQ_INT(maxSubarrays(a5, 2), 1);

    puts("2871. Split Array Into Maximum Number of Subarrays: OK");
    return 0;
}
