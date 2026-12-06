#include "test_util.h"

int minimumIndexSum(int *nums1, int *nums2, int numsSize);

int main(void)
{
    int a1[] = {3, 2, 1};
    int a2[] = {1, 3, 1};
    int b1[] = {5, 1, 2};
    int b2[] = {2, 1, 3};
    int c1[] = {6, 4};
    int c2[] = {7, 8};

    CHECK_EQ_INT(minimumIndexSum(a1, a2, 3), 1);
    CHECK_EQ_INT(minimumIndexSum(b1, b2, 3), 2);
    CHECK_EQ_INT(minimumIndexSum(c1, c2, 2), -1);

    puts("3682. Minimum Index Sum of Common Elements: OK");
    return 0;
}
