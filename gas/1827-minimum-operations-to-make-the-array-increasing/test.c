#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minOperationsIncreasing(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 1, 1};
    CHECK_EQ_INT(minOperationsIncreasing(a1, 3), 3);

    int a2[] = {1, 5, 2, 4, 1};
    CHECK_EQ_INT(minOperationsIncreasing(a2, 5), 14);

    int a3[] = {8};
    CHECK_EQ_INT(minOperationsIncreasing(a3, 1), 0);

    int a4[] = {3, 2, 1};
    CHECK_EQ_INT(minOperationsIncreasing(a4, 3), 6);

    int a5[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minOperationsIncreasing(a5, 4), 0);

    int a6[] = {0, 0, 0, 0};
    CHECK_EQ_INT(minOperationsIncreasing(a6, 4), 6);

    int a7[] = {5, 4, 3, 2, 1};
    CHECK_EQ_INT(minOperationsIncreasing(a7, 5), 20);

    int a8[] = {2, 1};
    CHECK_EQ_INT(minOperationsIncreasing(a8, 2), 2);

    int a9[] = {9, 1, 9, 1, 9};
    CHECK_EQ_INT(minOperationsIncreasing(a9, 5), 26);

    puts("1827. Minimum Operations to Make the Array Increasing: OK");
    return 0;
}
