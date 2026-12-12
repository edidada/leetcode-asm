#include "test_util.h"

int minimumDifference(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 4, 5};
    CHECK_EQ_INT(minimumDifference(a1, 4, 3), 0);

    int a2[] = {4, 5};
    CHECK_EQ_INT(minimumDifference(a2, 2, 2), 2);

    int a3[] = {1};
    CHECK_EQ_INT(minimumDifference(a3, 1, 100), 99);

    int a4[] = {1, 3, 1, 3};
    CHECK_EQ_INT(minimumDifference(a4, 4, 1), 0);

    puts("3171. Find Subarray With Bitwise OR Closest to K: OK");
    return 0;
}
