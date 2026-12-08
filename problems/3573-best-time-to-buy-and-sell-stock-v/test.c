#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximumProfit(int *prices, int pricesSize, int k);

int main(void)
{
    int p1[] = {1, 7, 9, 8, 2};
    CHECK_EQ_INT(maximumProfit(p1, 5, 2), 14);

    int p2[] = {12, 16, 19, 19, 8, 1, 19, 13, 9};
    CHECK_EQ_INT(maximumProfit(p2, 9, 3), 36);

    int p3[] = {1, 2};
    CHECK_EQ_INT(maximumProfit(p3, 2, 1), 1);

    int p4[] = {5, 4, 3};
    CHECK_EQ_INT(maximumProfit(p4, 3, 1), 2);

    int p5[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maximumProfit(p5, 4, 2), 3);

    int p6[] = {3, 3};
    CHECK_EQ_INT(maximumProfit(p6, 2, 1), 0);

    int p7[] = {10, 1, 10, 1};
    CHECK_EQ_INT(maximumProfit(p7, 4, 2), 18);

    puts("3573. Best Time to Buy and Sell Stock V: OK");
    return 0;
}
