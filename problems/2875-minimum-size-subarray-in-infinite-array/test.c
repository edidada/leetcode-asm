#include "test_util.h"

int minSizeSubarray(int *nums, int numsSize, int target);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(minSizeSubarray(a1, 3, 5), 2);
    CHECK_EQ_INT(minSizeSubarray(a1, 3, 10), 5);
    CHECK_EQ_INT(minSizeSubarray(a1, 3, 3), 1);

    int a2[] = {1, 1, 1};
    CHECK_EQ_INT(minSizeSubarray(a2, 3, 4), 4);

    int a3[] = {2};
    CHECK_EQ_INT(minSizeSubarray(a3, 1, 3), -1);

    int a4[] = {5, 5};
    CHECK_EQ_INT(minSizeSubarray(a4, 2, 10), 2);

    int a5[] = {1, 2, 3};
    CHECK_EQ_INT(minSizeSubarray(a5, 3, 4), 2);

    puts("2875. Minimum Size Subarray in Infinite Array: OK");
    return 0;
}
