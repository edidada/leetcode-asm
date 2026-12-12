#include <stdbool.h>
#include "test_util.h"

int maxValidPairSum(int *nums, int numsSize, int k);

int main(void)
{
    int a1[5] = {1, 3, 5, 2, 8};
    CHECK_EQ_INT(maxValidPairSum(a1, 5, 2), 13);

    int a2[3] = {5, 1, 9};
    CHECK_EQ_INT(maxValidPairSum(a2, 3, 1), 14);

    int a3[2] = {1, 2};
    CHECK_EQ_INT(maxValidPairSum(a3, 2, 1), 3);

    int a4[6] = {9, 1, 1, 1, 1, 8};
    CHECK_EQ_INT(maxValidPairSum(a4, 6, 4), 17);

    puts("3979. Maximum Valid Pair Sum: OK");
    return 0;
}