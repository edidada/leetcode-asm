#include "test_util.h"

int maxDotProduct(int *nums1, int nums1Size, int *nums2, int nums2Size);

int main(void)
{
    int a1[] = {2, 1, -2, 5}, a2[] = {3, 0, -6};
    CHECK_EQ_INT(maxDotProduct(a1, 4, a2, 3), 18);
    int b1[] = {3, -2}, b2[] = {2, -6, 7};
    CHECK_EQ_INT(maxDotProduct(b1, 2, b2, 3), 21);
    int c1[] = {-1, -1}, c2[] = {1, 1};
    CHECK_EQ_INT(maxDotProduct(c1, 2, c2, 2), -1);
    int d1[] = {-5, -1, -2}, d2[] = {3, 3};
    CHECK_EQ_INT(maxDotProduct(d1, 3, d2, 2), -3);
    puts("1458. Max Dot Product of Two Subsequences: OK");
    return 0;
}
