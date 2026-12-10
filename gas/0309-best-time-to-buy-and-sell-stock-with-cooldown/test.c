#include "leetcode.h"
#include "test_util.h"

int maxProfit(int *prices, int pricesSize);

int main(void)
{
    int a[] = {1, 2, 3, 0, 2};
    CHECK_EQ_INT(maxProfit(a, 5), 3);

    int b[] = {1};
    CHECK_EQ_INT(maxProfit(b, 1), 0);

    int c[] = {2, 1, 4};
    CHECK_EQ_INT(maxProfit(c, 3), 3);

    int d[] = {6, 1, 3, 2, 4, 7};
    CHECK_EQ_INT(maxProfit(d, 6), 6);

    puts("309. Best Time to Buy and Sell Stock with Cooldown: OK");
    return 0;
}
