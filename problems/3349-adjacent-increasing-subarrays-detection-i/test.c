#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool hasIncreasingSubarrays(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {2, 5, 7, 8, 9, 2, 3, 4, 3, 1};
    CHECK(hasIncreasingSubarrays(a1, 10, 3));

    int a2[] = {1, 2, 3, 4, 4, 4, 4, 5, 6, 7};
    CHECK(!hasIncreasingSubarrays(a2, 10, 5));

    int a3[] = {1, 2, 3, 4, 5, 6};
    CHECK(hasIncreasingSubarrays(a3, 6, 3));

    int a4[] = {1, 2, 3, 4};
    CHECK(hasIncreasingSubarrays(a4, 4, 2));

    int a5[] = {1, 2, 3};
    CHECK(!hasIncreasingSubarrays(a5, 3, 2));

    int a6[] = {9, 8};
    CHECK(hasIncreasingSubarrays(a6, 2, 1));

    puts("3349. Adjacent Increasing Subarrays Detection I: OK");
    return 0;
}
