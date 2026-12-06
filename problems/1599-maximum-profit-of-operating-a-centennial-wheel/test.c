#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minOperationsMaxProfit(int *customers, int customersSize,
                           int boardingCost, int runningCost);

int main(void)
{
    int a1[] = {8, 3};
    CHECK_EQ_INT(minOperationsMaxProfit(a1, 2, 5, 6), 3);

    int a2[] = {10, 9, 6};
    CHECK_EQ_INT(minOperationsMaxProfit(a2, 3, 6, 5), 7);

    int a3[] = {3, 4, 0, 5, 1};
    CHECK_EQ_INT(minOperationsMaxProfit(a3, 5, 1, 92), -1);

    int a4[] = {2};
    CHECK_EQ_INT(minOperationsMaxProfit(a4, 1, 2, 1), 1);

    puts("1599. Maximum Profit of Operating a Centennial Wheel: OK");
    return 0;
}
