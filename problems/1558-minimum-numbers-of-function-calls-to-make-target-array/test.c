#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperationsArray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 5};
    CHECK_EQ_INT(minOperationsArray(a1, 2), 5);

    int a2[] = {2, 2};
    CHECK_EQ_INT(minOperationsArray(a2, 2), 3);

    int a3[] = {4, 2, 5};
    CHECK_EQ_INT(minOperationsArray(a3, 3), 6);

    int a4[] = {0};
    CHECK_EQ_INT(minOperationsArray(a4, 1), 0);

    int a5[] = {0, 0};
    CHECK_EQ_INT(minOperationsArray(a5, 2), 0);

    int a6[] = {5};
    CHECK_EQ_INT(minOperationsArray(a6, 1), 4);

    puts("1558. Minimum Numbers of Function Calls to Make Target Array: OK");
    return 0;
}
