#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minOperationsK(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {5, 2, 5, 4, 5};
    CHECK_EQ_INT(minOperationsK(a1, 5, 2), 2);

    int a2[] = {2, 1, 2};
    CHECK_EQ_INT(minOperationsK(a2, 3, 2), -1);

    int a3[] = {9, 7, 5, 3};
    CHECK_EQ_INT(minOperationsK(a3, 4, 1), 4);

    int a4[] = {4, 4, 4};
    CHECK_EQ_INT(minOperationsK(a4, 3, 4), 0);

    int a5[] = {1, 1};
    CHECK_EQ_INT(minOperationsK(a5, 2, 1), 0);

    puts("3375. Minimum Operations to Make Array Values Equal to K: OK");
    return 0;
}
