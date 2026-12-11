#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maximumSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {18, 43, 36, 13, 7};
    CHECK_EQ_INT(maximumSum(a1, 5), 54);

    int a2[] = {10, 12, 19, 14};
    CHECK_EQ_INT(maximumSum(a2, 4), -1);

    int a3[] = {1, 1};
    CHECK_EQ_INT(maximumSum(a3, 2), 2);

    int a4[] = {9, 81};
    CHECK_EQ_INT(maximumSum(a4, 2), 90);

    int a5[] = {5};
    CHECK_EQ_INT(maximumSum(a5, 1), -1);

    int a6[] = {99, 99};
    CHECK_EQ_INT(maximumSum(a6, 2), 198);

    puts("2342. Max Sum of a Pair With Equal Sum of Digits: OK");
    return 0;
}
