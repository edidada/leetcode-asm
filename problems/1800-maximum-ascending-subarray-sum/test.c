#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maxAscendingSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {10, 20, 30, 5, 10, 50};
    CHECK_EQ_INT(maxAscendingSum(a1, 6), 65);

    int a2[] = {10, 20, 30, 40, 50};
    CHECK_EQ_INT(maxAscendingSum(a2, 5), 150);

    int a3[] = {12, 17, 15, 13, 10, 11, 12};
    CHECK_EQ_INT(maxAscendingSum(a3, 7), 33);

    int a4[] = {100};
    CHECK_EQ_INT(maxAscendingSum(a4, 1), 100);

    int a5[] = {3, 6, 10, 1, 8, 9, 9, 8, 9};
    CHECK_EQ_INT(maxAscendingSum(a5, 9), 19);

    int a6[] = {5, 4, 3, 2, 1};
    CHECK_EQ_INT(maxAscendingSum(a6, 5), 5);

    int a7[] = {1, 2, 3, 4, 5, 6};
    CHECK_EQ_INT(maxAscendingSum(a7, 6), 21);

    int a8[] = {2, 2, 2};
    CHECK_EQ_INT(maxAscendingSum(a8, 3), 2);

    int a9[] = {-5, -3, -1, -10};
    CHECK_EQ_INT(maxAscendingSum(a9, 4), -1);

    puts("1800. Maximum Ascending Subarray Sum: OK");
    return 0;
}
