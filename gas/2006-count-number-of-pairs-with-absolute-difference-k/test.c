#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countKDifference(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 2, 1};
    CHECK_EQ_INT(countKDifference(a1, 4, 1), 4);

    int a2[] = {1, 3};
    CHECK_EQ_INT(countKDifference(a2, 2, 3), 0);

    int a3[] = {3, 2, 1, 5, 4};
    CHECK_EQ_INT(countKDifference(a3, 5, 2), 3);

    int a4[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(countKDifference(a4, 5, 1), 4);

    int a5[] = {1, 1, 1};
    CHECK_EQ_INT(countKDifference(a5, 3, 0), 3);

    puts("2006. Count Number of Pairs With Absolute Difference K: OK");
    return 0;
}
