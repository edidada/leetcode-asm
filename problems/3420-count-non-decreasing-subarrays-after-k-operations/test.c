#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long countNonDecreasingSubarrays(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {6, 3, 1, 2, 4, 4};
    CHECK_EQ_INT(countNonDecreasingSubarrays(a1, 6, 7), 17);
    CHECK_EQ_INT(countNonDecreasingSubarrays(a1, 6, 0), 12);

    int a2[] = {1};
    CHECK_EQ_INT(countNonDecreasingSubarrays(a2, 1, 1), 1);

    int a3[] = {1, 2, 3, 4};
    CHECK_EQ_INT(countNonDecreasingSubarrays(a3, 4, 1), 10);

    int a4[] = {5, 4, 3, 2, 1};
    CHECK_EQ_INT(countNonDecreasingSubarrays(a4, 5, 1000000000), 15);

    int a5[] = {1, 1, 1, 1};
    CHECK_EQ_INT(countNonDecreasingSubarrays(a5, 4, 1), 10);

    int a6[] = {3, 1, 2};
    CHECK_EQ_INT(countNonDecreasingSubarrays(a6, 3, 1), 4);
    CHECK_EQ_INT(countNonDecreasingSubarrays(a6, 3, 0), 4);

    int a7[] = {2, 1};
    CHECK_EQ_INT(countNonDecreasingSubarrays(a7, 2, 1), 3);
    CHECK_EQ_INT(countNonDecreasingSubarrays(a7, 2, 0), 2);

    puts("3420. Count Non-Decreasing Subarrays After K Operations: OK");
    return 0;
}
