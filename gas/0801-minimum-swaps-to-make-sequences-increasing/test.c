#include "leetcode.h"
#include "test_util.h"

int minSwap(int *nums1, int nums1Size, int *nums2, int nums2Size);

int main(void)
{
    int a1[] = {1, 3, 5, 4}, a2[] = {1, 2, 3, 7};
    CHECK_EQ_INT(minSwap(a1, 4, a2, 4), 1);

    int b1[] = {13, 4, 34, 14, 40}, b2[] = {1, 28, 12, 39, 21};
    CHECK_EQ_INT(minSwap(b1, 5, b2, 5), 2);

    int c1[] = {0, 4, 4, 5, 9}, c2[] = {0, 1, 6, 8, 10};
    CHECK_EQ_INT(minSwap(c1, 5, c2, 5), 1);

    int d1[] = {1, 2}, d2[] = {1, 2};
    CHECK_EQ_INT(minSwap(d1, 2, d2, 2), 0);

    int e1[] = {1}, e2[] = {2};
    CHECK_EQ_INT(minSwap(e1, 1, e2, 1), 0);

    puts("801. Minimum Swaps To Make Sequences Increasing: OK");
    return 0;
}
