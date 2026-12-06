#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minOperationsX(int *nums, int numsSize, int x);

int main(void)
{
    int a1[] = {1, 1, 4, 2, 3};
    CHECK_EQ_INT(minOperationsX(a1, 5, 5), 2);

    int a2[] = {5, 6, 7, 8, 9};
    CHECK_EQ_INT(minOperationsX(a2, 5, 4), -1);

    int a3[] = {3, 2, 20, 1, 1, 3};
    CHECK_EQ_INT(minOperationsX(a3, 6, 10), 5);

    int a4[] = {1, 1};
    CHECK_EQ_INT(minOperationsX(a4, 2, 2), 2);

    int a5[] = {1, 1};
    CHECK_EQ_INT(minOperationsX(a5, 2, 3), -1);

    int a6[] = {2, 3, 1, 2, 4, 3};
    CHECK_EQ_INT(minOperationsX(a6, 6, 7), 2);

    puts("1658. Minimum Operations to Reduce X to Zero: OK");
    return 0;
}
