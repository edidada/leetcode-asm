#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximumMedianSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 1, 3, 2, 1, 3};
    CHECK_EQ_INT(maximumMedianSum(a1, 6), 5);

    int a2[] = {1, 1, 10, 10, 10, 10};
    CHECK_EQ_INT(maximumMedianSum(a2, 6), 20);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(maximumMedianSum(a3, 3), 2);

    int a4[] = {5, 5, 5};
    CHECK_EQ_INT(maximumMedianSum(a4, 3), 5);

    int a5[] = {1, 2, 3, 4, 5, 6, 7, 8, 9};
    CHECK_EQ_INT(maximumMedianSum(a5, 9), 18);

    puts("3627. Maximum Median Sum of Subsequences of Size 3: OK");
    return 0;
}
