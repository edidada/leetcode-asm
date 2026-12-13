#include "leetcode.h"
#include "test_util.h"

int findLength(int *nums1, int nums1Size, int *nums2, int nums2Size);

int main(void)
{
    int a[] = {1, 2, 3, 2, 1};
    int b[] = {3, 2, 1, 4, 7};
    CHECK_EQ_INT(findLength(a, 5, b, 5), 3);

    int c[] = {0, 0, 0, 0, 0};
    int d[] = {0, 0, 0, 0, 0};
    CHECK_EQ_INT(findLength(c, 5, d, 5), 5);

    int e[] = {1, 2};
    int f[] = {3, 4};
    CHECK_EQ_INT(findLength(e, 2, f, 2), 0);

    int g[] = {5, 4, 3, 2, 1};
    int h[] = {3, 2, 1};
    CHECK_EQ_INT(findLength(g, 5, h, 3), 3);

    puts("718. Maximum Length of Repeated Subarray: OK");
    return 0;
}
