#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int sumDivisibleByK(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 2, 3, 3, 3, 3, 4};
    CHECK_EQ_INT(sumDivisibleByK(a1, 8, 2), 16);

    int a2[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(sumDivisibleByK(a2, 5, 2), 0);

    int a3[] = {4, 4, 4, 1, 2, 3};
    CHECK_EQ_INT(sumDivisibleByK(a3, 6, 3), 12);

    int a4[] = {7};
    CHECK_EQ_INT(sumDivisibleByK(a4, 1, 1), 7);

    int a5[] = {1, 1, 2, 2, 2, 2};
    CHECK_EQ_INT(sumDivisibleByK(a5, 6, 2), 10);

    puts("3712. Sum of Elements With Frequency Divisible by K: OK");
    return 0;
}
