#include "test_util.h"

int minOperations(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 6, 3, 4};
    CHECK_EQ_INT(minOperations(a1, 4), 4);

    int a2[] = {2, 10, 6, 14};
    CHECK_EQ_INT(minOperations(a2, 4), -1);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(minOperations(a3, 3), 2);

    int a4[] = {2, 3};
    CHECK_EQ_INT(minOperations(a4, 2), 2);

    puts("2654. Minimum Number of Operations to Make All Array Elements Equal to 1: OK");
    return 0;
}
