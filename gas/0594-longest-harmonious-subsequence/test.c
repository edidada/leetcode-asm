#include "test_util.h"

int findLHS(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 3, 2, 2, 5, 2, 3, 7};
    CHECK_EQ_INT(findLHS(a1, 8), 5);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(findLHS(a2, 4), 2);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(findLHS(a3, 4), 0);

    int a4[] = {1, 2, 2, 1};
    CHECK_EQ_INT(findLHS(a4, 4), 4);

    puts("594. Longest Harmonious Subsequence: OK");
    return 0;
}
