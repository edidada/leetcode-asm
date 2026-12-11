#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int sumIndicesWithKSetBits(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {5, 10, 1, 5, 2};
    CHECK_EQ_INT(sumIndicesWithKSetBits(a1, 5, 1), 13);
    CHECK_EQ_INT(sumIndicesWithKSetBits(a1, 5, 2), 5);

    int a2[] = {4, 3, 2, 1};
    CHECK_EQ_INT(sumIndicesWithKSetBits(a2, 4, 2), 1);

    int a3[] = {1, 2, 3, 4};
    CHECK_EQ_INT(sumIndicesWithKSetBits(a3, 4, 0), 1);

    int a4[] = {7};
    CHECK_EQ_INT(sumIndicesWithKSetBits(a4, 1, 0), 7);

    int a5[] = {1, 1, 1, 1, 1, 1, 1, 1};
    CHECK_EQ_INT(sumIndicesWithKSetBits(a5, 8, 1), 3);

    puts("2859. Sum of Values at Indices With K Set Bits: OK");
    return 0;
}
