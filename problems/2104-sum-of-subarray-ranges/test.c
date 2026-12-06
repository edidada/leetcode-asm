#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long subArrayRanges(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(subArrayRanges(a1, 3), 4);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(subArrayRanges(a2, 4), 10);

    int a3[] = {5, 5, 5};
    CHECK_EQ_INT(subArrayRanges(a3, 3), 0);

    int a4[] = {-1, 0};
    CHECK_EQ_INT(subArrayRanges(a4, 2), 1);

    int a5[] = {4, -2, -3, 4, 1};
    CHECK_EQ_INT(subArrayRanges(a5, 5), 59);

    puts("2104. Sum of Subarray Ranges: OK");
    return 0;
}
