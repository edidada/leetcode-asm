#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int waysToMakeFair(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 1, 6, 4};
    CHECK_EQ_INT(waysToMakeFair(a1, 4), 1);

    int a2[] = {1, 1, 1};
    CHECK_EQ_INT(waysToMakeFair(a2, 3), 3);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(waysToMakeFair(a3, 3), 0);

    int a4[] = {1};
    CHECK_EQ_INT(waysToMakeFair(a4, 1), 1);

    puts("1664. Ways to Make a Fair Array: OK");
    return 0;
}
