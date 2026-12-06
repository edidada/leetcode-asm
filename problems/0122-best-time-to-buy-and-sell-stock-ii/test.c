#include "test_util.h"

int maxProfit(int *prices, int pricesSize);

int main(void)
{
    int a1[] = {7, 1, 5, 3, 6, 4};
    CHECK_EQ_INT(maxProfit(a1, 6), 7);

    int a2[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maxProfit(a2, 5), 4);

    int a3[] = {7, 6, 4, 3, 1};
    CHECK_EQ_INT(maxProfit(a3, 5), 0);

    int a4[] = {5};
    CHECK_EQ_INT(maxProfit(a4, 1), 0);

    puts("122. Best Time to Buy and Sell Stock II: OK");
    return 0;
}
