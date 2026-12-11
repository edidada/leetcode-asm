#include "test_util.h"

int validPartition(int *nums, int numsSize);

int main(void)
{
    int a1[] = {4, 4, 4, 5, 6};
    CHECK_EQ_INT(validPartition(a1, 5), 1);

    int a2[] = {1, 1, 1, 2};
    CHECK_EQ_INT(validPartition(a2, 4), 0);

    int a3[] = {1, 1};
    CHECK_EQ_INT(validPartition(a3, 2), 1);

    int a4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(validPartition(a4, 4), 0);

    int a5[] = {1, 1, 2, 2};
    CHECK_EQ_INT(validPartition(a5, 4), 1);

    int a6[] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(validPartition(a6, 5), 1);

    puts("2369. Check if There is a Valid Partition For The Array: OK");
    return 0;
}
