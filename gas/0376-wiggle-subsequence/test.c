#include "leetcode.h"
#include "test_util.h"

int wiggleMaxLength(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 7, 4, 9, 2, 5};
    CHECK_EQ_INT(wiggleMaxLength(a, 6), 6);

    int b[] = {1, 17, 5, 10, 13, 15, 10, 5, 16, 8};
    CHECK_EQ_INT(wiggleMaxLength(b, 10), 7);

    int c[] = {1, 2, 3, 4, 5, 6, 7, 8, 9};
    CHECK_EQ_INT(wiggleMaxLength(c, 9), 2);

    int d[] = {0, 0};
    CHECK_EQ_INT(wiggleMaxLength(d, 2), 1);

    puts("376. Wiggle Subsequence: OK");
    return 0;
}
