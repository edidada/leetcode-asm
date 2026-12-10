#include "test_util.h"

int lengthOfLIS(int *nums, int numsSize);

int main(void)
{
    int a[] = {10, 9, 2, 5, 3, 7, 101, 18};
    CHECK_EQ_INT(lengthOfLIS(a, 8), 4);

    int b[] = {0, 1, 0, 3, 2, 3};
    CHECK_EQ_INT(lengthOfLIS(b, 6), 4);

    int c[] = {7, 7, 7, 7};
    CHECK_EQ_INT(lengthOfLIS(c, 4), 1);

    int d[] = {1};
    CHECK_EQ_INT(lengthOfLIS(d, 1), 1);

    int e[] = {4, 10, 4, 3, 8, 9};
    CHECK_EQ_INT(lengthOfLIS(e, 6), 3);

    puts("300. Longest Increasing Subsequence: OK");
    return 0;
}
