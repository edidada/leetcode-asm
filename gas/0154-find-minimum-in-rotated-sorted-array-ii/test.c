#include "leetcode.h"
#include "test_util.h"

int findMinII(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 3, 5};
    CHECK_EQ_INT(findMinII(a, 3), 1);

    int b[] = {2, 2, 2, 0, 1};
    CHECK_EQ_INT(findMinII(b, 5), 0);

    int c[] = {10, 1, 10, 10, 10};
    CHECK_EQ_INT(findMinII(c, 5), 1);

    int d[] = {1, 1};
    CHECK_EQ_INT(findMinII(d, 2), 1);

    int e[] = {3, 3, 1, 3};
    CHECK_EQ_INT(findMinII(e, 4), 1);

    puts("154. Find Minimum in Rotated Sorted Array II: OK");
    return 0;
}