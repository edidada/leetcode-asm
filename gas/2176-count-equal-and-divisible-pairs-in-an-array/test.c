#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countPairsDivisible(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {3, 1, 2, 2, 2, 1, 3};
    CHECK_EQ_INT(countPairsDivisible(a1, 7, 2), 4);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(countPairsDivisible(a2, 4, 1), 0);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(countPairsDivisible(a3, 4, 1), 6);

    int a4[] = {5, 5, 5};
    CHECK_EQ_INT(countPairsDivisible(a4, 3, 2), 3);

    int a5[] = {2, 2};
    CHECK_EQ_INT(countPairsDivisible(a5, 2, 3), 1);

    int a6[] = {1, 1, 1};
    CHECK_EQ_INT(countPairsDivisible(a6, 3, 3), 2);

    int a7[] = {7};
    CHECK_EQ_INT(countPairsDivisible(a7, 1, 5), 0);

    puts("2176. Count Equal and Divisible Pairs in an Array: OK");
    return 0;
}
