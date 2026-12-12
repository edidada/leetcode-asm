#include "test_util.h"

long long maxAlternatingSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(maxAlternatingSum(a1, 3), 12);

    int a2[] = {1, -1, 2, -2, 3, -3};
    CHECK_EQ_INT(maxAlternatingSum(a2, 6), 16);

    int a3[] = {5};
    CHECK_EQ_INT(maxAlternatingSum(a3, 1), 25);

    int a4[] = {0, 0};
    CHECK_EQ_INT(maxAlternatingSum(a4, 2), 0);

    puts("3727. Maximum Alternating Sum of Squares: OK");
    return 0;
}
