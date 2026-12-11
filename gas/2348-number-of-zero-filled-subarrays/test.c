#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long zeroFilledSubarray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 3, 0, 0, 2, 0, 0, 4};
    CHECK_EQ_INT(zeroFilledSubarray(a1, 8), 6);

    int a2[] = {0, 0, 0, 2, 0, 0};
    CHECK_EQ_INT(zeroFilledSubarray(a2, 6), 9);

    int a3[] = {2, 10, 2019};
    CHECK_EQ_INT(zeroFilledSubarray(a3, 3), 0);

    int a4[] = {0};
    CHECK_EQ_INT(zeroFilledSubarray(a4, 1), 1);

    int a5[] = {0, 0, 0, 0};
    CHECK_EQ_INT(zeroFilledSubarray(a5, 4), 10);

    puts("2348. Number of Zero-Filled Subarrays: OK");
    return 0;
}
