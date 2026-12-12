#include "test_util.h"

long long numberOfSubsequences(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 3, 6, 1};
    CHECK_EQ_INT(numberOfSubsequences(a1, 7), 1);

    int a2[] = {3, 4, 3, 4, 3, 4, 3, 4};
    CHECK_EQ_INT(numberOfSubsequences(a2, 8), 3);

    int a3[] = {1, 2, 3, 4};
    CHECK_EQ_INT(numberOfSubsequences(a3, 4), 0);

    int a4[] = {2, 2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(numberOfSubsequences(a4, 7), 1);

    puts("3404. Count Special Subsequences: OK");
    return 0;
}
