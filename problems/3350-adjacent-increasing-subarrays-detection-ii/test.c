#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxIncreasingSubarrays(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 5, 7, 8, 9, 2, 3, 4, 3, 1};
    CHECK_EQ_INT(maxIncreasingSubarrays(a1, 10), 3);

    int a2[] = {1, 2, 3, 4, 4, 4, 4, 5, 6, 7};
    CHECK_EQ_INT(maxIncreasingSubarrays(a2, 10), 2);

    int a3[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maxIncreasingSubarrays(a3, 4), 2);

    int a4[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maxIncreasingSubarrays(a4, 5), 2);

    int a5[] = {1, 2, 3, 4, 5, 6};
    CHECK_EQ_INT(maxIncreasingSubarrays(a5, 6), 3);

    int a6[] = {9, 8};
    CHECK_EQ_INT(maxIncreasingSubarrays(a6, 2), 1);

    int a7[] = {1, 2, 3};
    CHECK_EQ_INT(maxIncreasingSubarrays(a7, 3), 1);

    puts("3350. Adjacent Increasing Subarrays Detection II: OK");
    return 0;
}
