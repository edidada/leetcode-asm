#include "test_util.h"

int maxNonDecreasingLength(int *nums1, int nums1Size, int *nums2, int nums2Size);

int main(void)
{
    int a1[] = {2, 3, 1};
    int b1[] = {1, 2, 1};
    CHECK_EQ_INT(maxNonDecreasingLength(a1, 3, b1, 3), 2);

    int a2[] = {1, 3, 2, 1};
    int b2[] = {2, 2, 3, 4};
    CHECK_EQ_INT(maxNonDecreasingLength(a2, 4, b2, 4), 4);

    int a3[] = {1, 1};
    int b3[] = {1, 1};
    CHECK_EQ_INT(maxNonDecreasingLength(a3, 2, b3, 2), 2);

    puts("2771. Longest Non-decreasing Subarray From Two Arrays: OK");
    return 0;
}
