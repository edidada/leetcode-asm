#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperationsEmpty(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 3, 3, 2, 2, 4, 2, 3, 4};
    CHECK_EQ_INT(minOperationsEmpty(a1, 9), 4);

    int a2[] = {2, 1, 2, 2, 3, 3};
    CHECK_EQ_INT(minOperationsEmpty(a2, 6), -1);

    int a3[] = {2, 2};
    CHECK_EQ_INT(minOperationsEmpty(a3, 2), 1);

    int a4[] = {2, 2, 2};
    CHECK_EQ_INT(minOperationsEmpty(a4, 3), 1);

    int a5[] = {2, 2, 2, 2};
    CHECK_EQ_INT(minOperationsEmpty(a5, 4), 2);

    int a6[] = {2, 2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(minOperationsEmpty(a6, 7), 3);

    puts("2870. Minimum Number of Operations to Make Array Empty: OK");
    return 0;
}
