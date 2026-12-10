#include "test_util.h"

int longestArithSeqLength(int *nums, int numsSize);

int main(void)
{
    int a[4] = {3, 6, 9, 12};
    CHECK_EQ_INT(longestArithSeqLength(a, 4), 4);
    int b[5] = {9, 4, 7, 2, 10};
    CHECK_EQ_INT(longestArithSeqLength(b, 5), 3);
    int c[7] = {20, 1, 15, 3, 10, 5, 8};
    CHECK_EQ_INT(longestArithSeqLength(c, 7), 4);
    int d[2] = {1, 1};
    CHECK_EQ_INT(longestArithSeqLength(d, 2), 2);
    int e[3] = {0, 500, 0};
    CHECK_EQ_INT(longestArithSeqLength(e, 3), 2);
    puts("1027. Longest Arithmetic Subsequence: OK");
    return 0;
}