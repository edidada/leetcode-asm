#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumProfit(int *present, int presentSize, int *future, int futureSize,
                  int budget);

int main(void)
{
    int p1[] = {5, 4, 6, 2, 3};
    int f1[] = {8, 5, 4, 3, 5};
    CHECK_EQ_INT(maximumProfit(p1, 5, f1, 5, 10), 6);

    int p2[] = {6, 5, 5};
    int f2[] = {12, 10, 9};
    CHECK_EQ_INT(maximumProfit(p2, 3, f2, 3, 8), 6);

    int p3[] = {3, 4, 5};
    int f3[] = {6, 7, 8};
    CHECK_EQ_INT(maximumProfit(p3, 3, f3, 3, 6), 3);

    int p4[] = {1, 2, 3};
    int f4[] = {2, 4, 6};
    CHECK_EQ_INT(maximumProfit(p4, 3, f4, 3, 6), 6);

    int p5[] = {10};
    int f5[] = {5};
    CHECK_EQ_INT(maximumProfit(p5, 1, f5, 1, 10), 0);

    puts("2291. Maximum Profit From Trading Stocks: OK");
    return 0;
}
