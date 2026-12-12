#include "test_util.h"

int maximumLength(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 1, 1, 3};
    CHECK_EQ_INT(maximumLength(a1, 5, 2), 4);

    int a2[] = {1, 2, 3, 4, 5, 1};
    CHECK_EQ_INT(maximumLength(a2, 6, 0), 2);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(maximumLength(a3, 3, 1), 2);

    int a4[] = {1, 1, 1};
    CHECK_EQ_INT(maximumLength(a4, 3, 0), 3);

    puts("3176. Find the Maximum Length of a Good Subsequence I: OK");
    return 0;
}
