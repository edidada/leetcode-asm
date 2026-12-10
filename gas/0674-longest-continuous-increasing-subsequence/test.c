#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 3, 5, 4, 7};
    CHECK_EQ_INT(findLengthOfLCIS(a1, 5), 3);

    int a2[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(findLengthOfLCIS(a2, 5), 1);

    int a3[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(findLengthOfLCIS(a3, 5), 5);

    int a4[] = {2, 1};
    CHECK_EQ_INT(findLengthOfLCIS(a4, 2), 1);

    int a5[] = {1};
    CHECK_EQ_INT(findLengthOfLCIS(a5, 1), 1);

    CHECK_EQ_INT(findLengthOfLCIS(a5, 0), 0);

    puts("674. Longest Continuous Increasing Subsequence: OK");
    return 0;
}
