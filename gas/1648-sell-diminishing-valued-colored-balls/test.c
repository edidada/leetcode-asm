#include "test_util.h"

int maxProfit(int *inventory, int inventorySize, int orders);

int main(void)
{
    int a[] = {2, 5};
    CHECK_EQ_INT(maxProfit(a, 2, 4), 14);
    int b[] = {3, 5};
    CHECK_EQ_INT(maxProfit(b, 2, 6), 19);
    int c[] = {2, 8, 4, 10, 6};
    CHECK_EQ_INT(maxProfit(c, 5, 20), 110);
    int d[] = {1000000000};
    CHECK_EQ_INT(maxProfit(d, 1, 1000000000), 21);
    int e[] = {1, 1, 1};
    CHECK_EQ_INT(maxProfit(e, 3, 2), 2);
    puts("1648. Sell Diminishing-Valued Colored Balls: OK");
    return 0;
}
