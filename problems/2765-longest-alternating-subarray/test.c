#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int alternatingSubarray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 3, 4, 3, 4};
    CHECK_EQ_INT(alternatingSubarray(a1, 5), 4);

    int a2[] = {4, 5, 6};
    CHECK_EQ_INT(alternatingSubarray(a2, 3), 2);

    int a3[] = {1, 1};
    CHECK_EQ_INT(alternatingSubarray(a3, 2), -1);

    int a4[] = {1, 2, 1, 2, 1};
    CHECK_EQ_INT(alternatingSubarray(a4, 5), 5);

    int a5[] = {5, 4, 3, 2};
    CHECK_EQ_INT(alternatingSubarray(a5, 4), -1);

    puts("2765. Longest Alternating Subarray: OK");
    return 0;
}
