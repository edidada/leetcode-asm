#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a[] = {1, 3, 5, 4, 7};
    CHECK_EQ_INT(findNumberOfLIS(a, 5), 2);

    int b[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(findNumberOfLIS(b, 5), 5);

    int c[] = {1, 2, 4, 3, 5, 4, 7, 2};
    CHECK_EQ_INT(findNumberOfLIS(c, 8), 3);

    int d[] = {1};
    CHECK_EQ_INT(findNumberOfLIS(d, 1), 1);

    puts("673. Number of Longest Increasing Subsequence: OK");
    return 0;
}