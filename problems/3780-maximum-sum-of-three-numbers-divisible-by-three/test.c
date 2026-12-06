#include "test_util.h"

int maxSumDivThree(int *nums, int numsSize);

int main(void)
{
    int a[] = {4, 2, 3, 1};
    int b[] = {2, 1, 5};
    int c[] = {1, 2, 3, 4, 5};
    int d[] = {3, 6, 9};

    CHECK_EQ_INT(maxSumDivThree(a, 4), 9);
    CHECK_EQ_INT(maxSumDivThree(b, 3), 0);
    CHECK_EQ_INT(maxSumDivThree(c, 5), 12);
    CHECK_EQ_INT(maxSumDivThree(d, 3), 18);

    puts("3780. Maximum Sum of Three Numbers Divisible by Three: OK");
    return 0;
}
