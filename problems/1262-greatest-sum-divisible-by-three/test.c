#include "test_util.h"

int maxSumDivThree(int *nums, int numsSize);

int main(void)
{
    int a[5] = {3, 6, 5, 1, 8};
    CHECK_EQ_INT(maxSumDivThree(a, 5), 18);

    int b[1] = {4};
    CHECK_EQ_INT(maxSumDivThree(b, 1), 0);

    int d[4] = {1, 2, 3, 4};
    CHECK_EQ_INT(maxSumDivThree(d, 4), 9);

    int e[4] = {2, 6, 2, 2};
    CHECK_EQ_INT(maxSumDivThree(e, 4), 12);

    int f[3] = {1, 1, 1};
    CHECK_EQ_INT(maxSumDivThree(f, 3), 3);
    puts("1262. Greatest Sum Divisible by Three: OK");
    return 0;
}