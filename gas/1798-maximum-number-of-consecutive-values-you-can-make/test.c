#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int getMaximumConsecutive(int *coins, int coinsSize);

int main(void)
{
    int a1[] = {1, 3};
    CHECK_EQ_INT(getMaximumConsecutive(a1, 2), 2);

    int a2[] = {1, 1, 1, 4};
    CHECK_EQ_INT(getMaximumConsecutive(a2, 4), 8);

    int a3[] = {1, 4, 10, 3, 1};
    CHECK_EQ_INT(getMaximumConsecutive(a3, 5), 20);

    int a4[] = {1, 2, 5};
    CHECK_EQ_INT(getMaximumConsecutive(a4, 3), 4);

    int a5[] = {5};
    CHECK_EQ_INT(getMaximumConsecutive(a5, 1), 1);

    int a6[] = {2};
    CHECK_EQ_INT(getMaximumConsecutive(a6, 1), 1);

    puts("1798. Maximum Number of Consecutive Values You Can Make: OK");
    return 0;
}
