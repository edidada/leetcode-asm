#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countPartitions(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(countPartitions(a1, 3, 1), 3);

    int a2[] = {1, 1, 1};
    CHECK_EQ_INT(countPartitions(a2, 3, 0), 4);

    int a3[] = {1, 3, 2};
    CHECK_EQ_INT(countPartitions(a3, 3, 1), 2);

    int a4[] = {5};
    CHECK_EQ_INT(countPartitions(a4, 1, 0), 1);

    int a5[] = {1, 5, 2, 4};
    CHECK_EQ_INT(countPartitions(a5, 4, 3), 4);

    int a6[] = {9, 4, 1, 3, 7};
    CHECK_EQ_INT(countPartitions(a6, 5, 4), 6);

    puts("3578. Count Partitions With Max-Min Difference at Most K: OK");
    return 0;
}
