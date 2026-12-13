#include "test_util.h"

int maxProfit188(int k, int *prices, int pricesSize);

int main(void)
{
    {
        int p[] = {2, 4, 1};
        CHECK_EQ_INT(maxProfit188(2, p, 3), 2);
    }
    {
        int p[] = {3, 2, 6, 5, 0, 3};
        CHECK_EQ_INT(maxProfit188(2, p, 6), 7);
    }
    {
        int p[] = {3, 2, 6, 5, 0, 3};
        CHECK_EQ_INT(maxProfit188(0, p, 6), 0);
    }
    {
        int p[] = {1, 2, 3, 4, 5};
        CHECK_EQ_INT(maxProfit188(100, p, 5), 4);
    }

    puts("188. Best Time to Buy and Sell Stock IV: OK");
    return 0;
}