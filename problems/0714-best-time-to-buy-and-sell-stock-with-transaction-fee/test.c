#include "leetcode.h"
#include "test_util.h"

int maxProfit714(int *prices, int pricesSize, int fee);

int main(void)
{
    int a[] = {1, 3, 2, 8, 4, 9};
    CHECK_EQ_INT(maxProfit714(a, 6, 2), 8);

    int b[] = {1, 3, 7, 5, 10, 3};
    CHECK_EQ_INT(maxProfit714(b, 6, 3), 6);

    int c[] = {1};
    CHECK_EQ_INT(maxProfit714(c, 1, 1), 0);

    int d[] = {9, 8, 7, 1, 2};
    CHECK_EQ_INT(maxProfit714(d, 5, 3), 0);

    puts("714. Best Time to Buy and Sell Stock with Transaction Fee: OK");
    return 0;
}
