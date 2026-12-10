#include "test_util.h"

int largestSumAfterKNegations(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {4, 2, 3};
    CHECK_EQ_INT(largestSumAfterKNegations(a1, 3, 1), 5);

    int a2[] = {3, -1, 0, 2};
    CHECK_EQ_INT(largestSumAfterKNegations(a2, 4, 3), 6);

    int a3[] = {2, -3, -1, 5, -4};
    CHECK_EQ_INT(largestSumAfterKNegations(a3, 5, 2), 13);

    int a4[] = {2, -3, -1, 5, -4};
    CHECK_EQ_INT(largestSumAfterKNegations(a4, 5, 5), 15);

    int a5[] = {-8, 3};
    CHECK_EQ_INT(largestSumAfterKNegations(a5, 2, 1), 11);

    puts("1005. Maximize Sum Of Array After K Negations: OK");
    return 0;
}
