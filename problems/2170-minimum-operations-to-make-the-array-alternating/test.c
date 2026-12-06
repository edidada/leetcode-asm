#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperationsAlternating(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 1, 3, 2, 4, 3};
    CHECK_EQ_INT(minOperationsAlternating(a1, 6), 3);

    int a2[] = {1, 2, 2, 2, 2};
    CHECK_EQ_INT(minOperationsAlternating(a2, 5), 2);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(minOperationsAlternating(a3, 4), 2);

    int a4[] = {1, 2};
    CHECK_EQ_INT(minOperationsAlternating(a4, 2), 0);

    int a5[] = {1, 1, 2, 2};
    CHECK_EQ_INT(minOperationsAlternating(a5, 4), 2);

    int a6[] = {1, 1, 1, 2};
    CHECK_EQ_INT(minOperationsAlternating(a6, 4), 1);

    int a7[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minOperationsAlternating(a7, 4), 2);

    int a8[] = {100000, 100000};
    CHECK_EQ_INT(minOperationsAlternating(a8, 2), 1);

    puts("2170. Minimum Operations to Make the Array Alternating: OK");
    return 0;
}
