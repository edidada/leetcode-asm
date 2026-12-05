#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minimumSumSubarray(int *nums, int numsSize, int l, int r);

int main(void)
{
    int a1[] = {3, -2, 1, 4};
    CHECK_EQ_INT(minimumSumSubarray(a1, 4, 2, 3), 1);

    int a2[] = {-2, 2, -3, 4, -1};
    CHECK_EQ_INT(minimumSumSubarray(a2, 5, 2, 3), 1);

    int a3[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minimumSumSubarray(a3, 4, 2, 4), 3);

    int a4[] = {-1, -1};
    CHECK_EQ_INT(minimumSumSubarray(a4, 2, 2, 2), -1);

    int a5[] = {1, 1, 1};
    CHECK_EQ_INT(minimumSumSubarray(a5, 3, 1, 1), 1);

    int a6[] = {5};
    CHECK_EQ_INT(minimumSumSubarray(a6, 1, 1, 1), 5);

    puts("3364. Minimum Positive Sum Subarray: OK");
    return 0;
}
