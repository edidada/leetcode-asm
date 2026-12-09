#include <stdbool.h>
#include "test_util.h"

int longestBalanced(int *nums, int numsSize);

int main(void)
{
    int a[] = {2, 5, 4, 3};
    CHECK_EQ_INT(longestBalanced(a, 4), 4);
    int b[] = {3, 2, 2, 5, 4};
    CHECK_EQ_INT(longestBalanced(b, 5), 5);
    int c[] = {1, 2, 3, 2};
    CHECK_EQ_INT(longestBalanced(c, 4), 3);
    int d[] = {1};
    CHECK_EQ_INT(longestBalanced(d, 1), 0);
    int e[] = {1, 1};
    CHECK_EQ_INT(longestBalanced(e, 2), 0);

    puts("3719. Longest Balanced Subarray I: OK");
    return 0;
}
