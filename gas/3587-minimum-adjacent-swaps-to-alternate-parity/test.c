#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minSwaps(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 4, 6, 5, 7};
    CHECK_EQ_INT(minSwaps(a1, 5), 3);

    int a2[] = {2, 4, 5, 7};
    CHECK_EQ_INT(minSwaps(a2, 4), 1);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(minSwaps(a3, 3), 0);

    int a4[] = {4, 5, 6, 8};
    CHECK_EQ_INT(minSwaps(a4, 4), -1);

    int a5[] = {1};
    CHECK_EQ_INT(minSwaps(a5, 1), 0);

    int a6[] = {2, 1};
    CHECK_EQ_INT(minSwaps(a6, 2), 0);

    int a7[] = {1, 2};
    CHECK_EQ_INT(minSwaps(a7, 2), 0);

    int a8[] = {2, 4, 1, 6, 3};
    CHECK_EQ_INT(minSwaps(a8, 5), 2);

    puts("3587. Minimum Adjacent Swaps to Alternate Parity: OK");
    return 0;
}
