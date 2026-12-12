#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximumTotalSum(int *maximumHeight, int maximumHeightSize);

int main(void)
{
    int a1[] = {2, 3, 4};
    CHECK_EQ_INT(maximumTotalSum(a1, 3), 9);

    int a2[] = {2, 2, 2};
    CHECK_EQ_INT(maximumTotalSum(a2, 3), -1);

    int a3[] = {5, 5, 5};
    CHECK_EQ_INT(maximumTotalSum(a3, 3), 12);

    int a4[] = {2, 3, 4, 3};
    CHECK_EQ_INT(maximumTotalSum(a4, 4), 10);

    int a5[] = {15, 10};
    CHECK_EQ_INT(maximumTotalSum(a5, 2), 25);

    int a6[] = {1, 1};
    CHECK_EQ_INT(maximumTotalSum(a6, 2), -1);

    int a7[] = {2, 2, 1};
    CHECK_EQ_INT(maximumTotalSum(a7, 3), -1);

    int a8[] = {1};
    CHECK_EQ_INT(maximumTotalSum(a8, 1), 1);

    puts("3301. Maximize the Total Height of Unique Towers: OK");
    return 0;
}
