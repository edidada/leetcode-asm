#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperations(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 6, 9};
    CHECK_EQ_INT(minOperations(a1, 3), 0);

    int a2[] = {9, 6, 3};
    CHECK_EQ_INT(minOperations(a2, 3), -1);

    int a3[] = {4, 2};
    CHECK_EQ_INT(minOperations(a3, 2), 1);

    int a4[] = {5, 3};
    CHECK_EQ_INT(minOperations(a4, 2), -1);

    int a5[] = {2, 1};
    CHECK_EQ_INT(minOperations(a5, 2), -1);

    int a6[] = {1, 1};
    CHECK_EQ_INT(minOperations(a6, 2), 0);

    int a7[] = {15, 4};
    CHECK_EQ_INT(minOperations(a7, 2), 1);

    int a8[] = {25, 7};
    CHECK_EQ_INT(minOperations(a8, 2), 1);

    int a9[] = {7, 7, 6};
    CHECK_EQ_INT(minOperations(a9, 3), -1);

    int a10[] = {21, 5};
    CHECK_EQ_INT(minOperations(a10, 2), 1);

    int a11[] = {12, 4, 4};
    CHECK_EQ_INT(minOperations(a11, 3), 1);

    int a12[] = {6, 2, 2};
    CHECK_EQ_INT(minOperations(a12, 3), 1);

    puts("3326. Minimum Division Operations to Make Array Non Decreasing: OK");
    return 0;
}
