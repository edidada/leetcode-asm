#include "test_util.h"

int maxUncrossedLines(int *nums1, int nums1Size, int *nums2, int nums2Size);

int main(void)
{
    int a1[3] = {1, 4, 2}, b1[3] = {1, 2, 4};
    CHECK_EQ_INT(maxUncrossedLines(a1, 3, b1, 3), 2);
    int a2[5] = {2, 5, 1, 2, 5}, b2[6] = {10, 5, 2, 1, 5, 2};
    CHECK_EQ_INT(maxUncrossedLines(a2, 5, b2, 6), 3);
    int a3[6] = {1, 3, 7, 1, 7, 5}, b3[5] = {1, 9, 2, 5, 1};
    CHECK_EQ_INT(maxUncrossedLines(a3, 6, b3, 5), 2);
    int a4[4] = {1, 1, 1, 1}, b4[4] = {1, 1, 1, 1};
    CHECK_EQ_INT(maxUncrossedLines(a4, 4, b4, 4), 4);
    puts("1035. Uncrossed Lines: OK");
    return 0;
}