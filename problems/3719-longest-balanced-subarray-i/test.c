#include "test_util.h"

int longestBalanced(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 5, 4, 3};
    CHECK_EQ_INT(longestBalanced(a1, 4), 4);

    int a2[] = {3, 2, 2, 5, 4};
    CHECK_EQ_INT(longestBalanced(a2, 5), 5);

    int a3[] = {1, 2, 3, 2};
    CHECK_EQ_INT(longestBalanced(a3, 4), 3);

    int a4[] = {2};
    CHECK_EQ_INT(longestBalanced(a4, 1), 0);

    puts("3719. Longest Balanced Subarray I: OK");
    return 0;
}
