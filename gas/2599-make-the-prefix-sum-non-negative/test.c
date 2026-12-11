#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int makePrefSumNonNegative(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 3, -1, 2, -3};
    CHECK_EQ_INT(makePrefSumNonNegative(a1, 5), 0);

    int a2[] = {-2, 3, -3};
    CHECK_EQ_INT(makePrefSumNonNegative(a2, 3), 1);

    int a3[] = {3, -5, 2};
    CHECK_EQ_INT(makePrefSumNonNegative(a3, 3), 1);

    int a4[] = {1, -2, -3, 4};
    CHECK_EQ_INT(makePrefSumNonNegative(a4, 4), 2);

    int a5[] = {-1, -1, -1};
    CHECK_EQ_INT(makePrefSumNonNegative(a5, 3), 3);

    puts("2599. Make the Prefix Sum Non-negative: OK");
    return 0;
}
