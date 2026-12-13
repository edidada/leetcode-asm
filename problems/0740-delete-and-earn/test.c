#include "leetcode.h"
#include "test_util.h"

int deleteAndEarn(int *nums, int numsSize);

int main(void)
{
    int a[] = {3, 4, 2};
    CHECK_EQ_INT(deleteAndEarn(a, 3), 6);

    int b[] = {2, 2, 3, 3, 3, 4};
    CHECK_EQ_INT(deleteAndEarn(b, 6), 9);

    int c[] = {3, 1};
    CHECK_EQ_INT(deleteAndEarn(c, 2), 3);

    int d[] = {8, 3, 3, 4, 4, 10};
    CHECK_EQ_INT(deleteAndEarn(d, 6), 18);

    puts("740. Delete and Earn: OK");
    return 0;
}
