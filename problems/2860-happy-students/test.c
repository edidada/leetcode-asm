#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countWays(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 1};
    CHECK_EQ_INT(countWays(a1, 2), 2);

    int a2[] = {6, 0, 3, 3, 6, 7, 2, 7};
    CHECK_EQ_INT(countWays(a2, 8), 3);

    int a3[] = {0};
    CHECK_EQ_INT(countWays(a3, 1), 1);

    int a4[] = {1};
    CHECK_EQ_INT(countWays(a4, 1), 1);

    int a5[] = {0, 0, 0};
    CHECK_EQ_INT(countWays(a5, 3), 1);

    puts("2860. Happy Students: OK");
    return 0;
}
