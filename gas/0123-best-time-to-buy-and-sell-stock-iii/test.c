#include "test_util.h"

int maxProfit3(int *prices, int pricesSize);

int main(void)
{
    int a[] = {3, 3, 5, 0, 0, 3, 1, 4};
    CHECK_EQ_INT(maxProfit3(a, 8), 6);

    int b[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maxProfit3(b, 5), 4);

    int c[] = {7, 6, 4, 3, 1};
    CHECK_EQ_INT(maxProfit3(c, 5), 0);

    int d[] = {1};
    CHECK_EQ_INT(maxProfit3(d, 1), 0);

    puts("123. Best Time to Buy and Sell Stock III: OK");
    return 0;
}
