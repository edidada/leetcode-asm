#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findValueOfPartition(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 3, 2, 4};
    CHECK_EQ_INT(findValueOfPartition(a1, 4), 1);

    int a2[] = {100, 1, 10};
    CHECK_EQ_INT(findValueOfPartition(a2, 3), 9);

    int a3[] = {5, 5};
    CHECK_EQ_INT(findValueOfPartition(a3, 2), 0);

    int a4[] = {-1, 0, 3, 10};
    CHECK_EQ_INT(findValueOfPartition(a4, 4), 1);

    puts("2740. Find the Value of the Partition: OK");
    return 0;
}
