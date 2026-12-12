#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int countPartitions(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 3, 4};
    CHECK_EQ_INT(countPartitions(a1, 3), 0);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(countPartitions(a2, 4), 3);

    int a3[] = {6, 6, 6};
    CHECK_EQ_INT(countPartitions(a3, 3), 2);

    int a4[] = {1, 1};
    CHECK_EQ_INT(countPartitions(a4, 2), 1);

    int a5[] = {1, 2};
    CHECK_EQ_INT(countPartitions(a5, 2), 0);

    puts("3432. Count Partitions with Even Sum Difference: OK");
    return 0;
}
