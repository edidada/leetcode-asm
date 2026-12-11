#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int partitionArray(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {3, 6, 1, 2, 5};
    CHECK_EQ_INT(partitionArray(a1, 5, 2), 2);

    int a2[] = {1, 2, 3};
    CHECK_EQ_INT(partitionArray(a2, 3, 1), 2);

    int a3[] = {2, 2, 2, 2};
    CHECK_EQ_INT(partitionArray(a3, 4, 0), 1);

    int a4[] = {1};
    CHECK_EQ_INT(partitionArray(a4, 1, 0), 1);

    int a5[] = {4, 2, 1, 3};
    CHECK_EQ_INT(partitionArray(a5, 4, 3), 1);

    int a6[] = {1, 10, 20, 30};
    CHECK_EQ_INT(partitionArray(a6, 4, 10), 2);

    puts("2294. Partition Array Such That Maximum Difference Is K: OK");
    return 0;
}
