#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maxProfit(int *prices, int pricesSize, int *strategy, int strategySize, int k);

int main(void)
{
    int p1[] = {4, 2, 8};
    int s1[] = {-1, 0, 1};
    CHECK_EQ_INT(maxProfit(p1, 3, s1, 3, 2), 10);

    int p2[] = {5, 4, 3};
    int s2[] = {1, 1, 0};
    CHECK_EQ_INT(maxProfit(p2, 3, s2, 3, 2), 9);

    int p3[] = {1, 1};
    int s3[] = {-1, 1};
    CHECK_EQ_INT(maxProfit(p3, 2, s3, 2, 2), 1);

    int p4[] = {1, 2, 3, 4};
    int s4[] = {-1, -1, -1, -1};
    CHECK_EQ_INT(maxProfit(p4, 4, s4, 4, 4), 3 + 4);

    puts("3652. Best Time to Buy and Sell Stock using Strategy: OK");
    return 0;
}
