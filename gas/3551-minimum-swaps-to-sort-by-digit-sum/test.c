#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minSwaps(int *nums, int numsSize);

int main(void)
{
    int a1[] = {4, 3, 2, 1};
    CHECK_EQ_INT(minSwaps(a1, 4), 2);

    int a2[] = {1, 2, 3};
    CHECK_EQ_INT(minSwaps(a2, 3), 0);

    int a3[] = {12, 21, 3};
    CHECK_EQ_INT(minSwaps(a3, 3), 2);

    int a4[] = {9, 1, 8, 2};
    CHECK_EQ_INT(minSwaps(a4, 4), 2);

    int a5[] = {10, 11, 12};
    CHECK_EQ_INT(minSwaps(a5, 3), 0);

    int a6[] = {1};
    CHECK_EQ_INT(minSwaps(a6, 1), 0);

    int a7[] = {3, 12, 21};
    CHECK_EQ_INT(minSwaps(a7, 3), 0);

    puts("3551. Minimum Swaps to Sort by Digit Sum: OK");
    return 0;
}
