#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minSubarray(int *nums, int numsSize, int p);

int main(void)
{
    int a1[] = {3, 1, 4, 2};
    CHECK_EQ_INT(minSubarray(a1, 4, 6), 1);

    int a2[] = {6, 3, 5, 2};
    CHECK_EQ_INT(minSubarray(a2, 4, 9), 2);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(minSubarray(a3, 3, 3), 0);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(minSubarray(a4, 3, 7), -1);

    int a5[] = {4, 4, 2};
    CHECK_EQ_INT(minSubarray(a5, 3, 4), 1);

    int a6[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minSubarray(a6, 4, 6), 1);

    puts("1590. Make Sum Divisible by P: OK");
    return 0;
}
