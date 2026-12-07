#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxIncreasingGroups(int *usageLimits, int usageLimitsSize);

int main(void)
{
    int a1[] = {1, 2, 5};
    CHECK_EQ_INT(maxIncreasingGroups(a1, 3), 3);

    int a2[] = {2, 1, 2};
    CHECK_EQ_INT(maxIncreasingGroups(a2, 3), 2);

    int a3[] = {1, 1};
    CHECK_EQ_INT(maxIncreasingGroups(a3, 2), 1);

    int a4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maxIncreasingGroups(a4, 4), 4);

    int a5[] = {9, 9, 9};
    CHECK_EQ_INT(maxIncreasingGroups(a5, 3), 3);

    puts("2263. Maximum Number of Groups With Increasing Length: OK");
    return 0;
}
