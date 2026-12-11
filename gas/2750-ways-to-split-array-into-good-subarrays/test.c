#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfGoodSubarraySplits(int *nums, int numsSize);

int main(void)
{
    int a1[] = {0, 1, 0, 0, 1};
    CHECK_EQ_INT(numberOfGoodSubarraySplits(a1, 5), 3);

    int a2[] = {0, 1, 0, 0, 1, 0, 0, 1};
    CHECK_EQ_INT(numberOfGoodSubarraySplits(a2, 8), 9);

    int a3[] = {1, 0, 0, 0, 1};
    CHECK_EQ_INT(numberOfGoodSubarraySplits(a3, 5), 4);

    int a4[] = {0, 0};
    CHECK_EQ_INT(numberOfGoodSubarraySplits(a4, 2), 0);

    int a5[] = {1};
    CHECK_EQ_INT(numberOfGoodSubarraySplits(a5, 1), 1);

    puts("2750. Ways to Split Array Into Good Subarrays: OK");
    return 0;
}
