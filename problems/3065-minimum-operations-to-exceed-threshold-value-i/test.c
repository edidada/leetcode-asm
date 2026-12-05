#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperationsThreshold(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {2, 11, 10, 1, 3};
    CHECK_EQ_INT(minOperationsThreshold(a1, 5, 10), 3);

    int a2[] = {1, 1, 2, 4, 9};
    CHECK_EQ_INT(minOperationsThreshold(a2, 5, 1), 0);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(minOperationsThreshold(a3, 3, 5), 3);

    int a4[] = {10, 10};
    CHECK_EQ_INT(minOperationsThreshold(a4, 2, 10), 0);

    int a5[] = {5};
    CHECK_EQ_INT(minOperationsThreshold(a5, 1, 6), 1);

    int a6[] = {9, 8, 7, 6};
    CHECK_EQ_INT(minOperationsThreshold(a6, 4, 7), 1);

    puts("3065. Minimum Operations to Exceed Threshold Value I: OK");
    return 0;
}
