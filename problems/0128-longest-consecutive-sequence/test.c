#include "leetcode.h"
#include "test_util.h"

int longestConsecutive(int *nums, int numsSize);

int main(void)
{
    int a[] = {100, 4, 200, 1, 3, 2};
    CHECK_EQ_INT(longestConsecutive(a, 6), 4);

    CHECK_EQ_INT(longestConsecutive(a, 0), 0);

    int b[] = {1, 2, 0, 1};
    CHECK_EQ_INT(longestConsecutive(b, 4), 3);

    int c[] = {0};
    CHECK_EQ_INT(longestConsecutive(c, 1), 1);

    int d[] = {9, 1, 4, 7, 3, -1, 0, 5, 8, -1, 6};
    CHECK_EQ_INT(longestConsecutive(d, 11), 7);

    puts("128. Longest Consecutive Sequence: OK");
    return 0;
}