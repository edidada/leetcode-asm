#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maxProductDifference(int *nums, int numsSize);

int main(void)
{
    int a1[] = {5, 6, 2, 7, 4};
    CHECK_EQ_INT(maxProductDifference(a1, 5), 34);

    int a2[] = {4, 2, 5, 9, 7, 4, 8};
    CHECK_EQ_INT(maxProductDifference(a2, 7), 64);

    int a3[] = {1, 6, 7, 5, 2, 4, 10, 6, 4};
    CHECK_EQ_INT(maxProductDifference(a3, 9), 68);

    int a4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maxProductDifference(a4, 4), 10);

    int a5[] = {10000, 10000, 1, 1};
    CHECK_EQ_INT(maxProductDifference(a5, 4), 99999999);

    int a6[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxProductDifference(a6, 4), 0);

    puts("1913. Maximum Product Difference Between Two Pairs: OK");
    return 0;
}
