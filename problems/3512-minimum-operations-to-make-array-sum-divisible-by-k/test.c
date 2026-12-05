#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperationsDivK(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(minOperationsDivK(a1, 3, 4), 2);

    int a2[] = {3, 1, 2};
    CHECK_EQ_INT(minOperationsDivK(a2, 3, 3), 0);

    int a3[] = {5};
    CHECK_EQ_INT(minOperationsDivK(a3, 1, 5), 0);

    int a4[] = {1};
    CHECK_EQ_INT(minOperationsDivK(a4, 1, 2), 1);

    int a5[] = {4, 3, 2};
    CHECK_EQ_INT(minOperationsDivK(a5, 3, 3), 0);

    puts("3512. Minimum Operations to Make Array Sum Divisible by K: OK");
    return 0;
}
