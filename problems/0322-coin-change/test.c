#include "test_util.h"

int coinChange(int *coins, int coinsSize, int amount);

int main(void)
{
    int a[] = {1, 2, 5};
    CHECK_EQ_INT(coinChange(a, 3, 11), 3);

    int b[] = {2};
    CHECK_EQ_INT(coinChange(b, 1, 3), -1);

    int c[] = {1};
    CHECK_EQ_INT(coinChange(c, 1, 0), 0);

    int d[] = {2, 5, 10, 1};
    CHECK_EQ_INT(coinChange(d, 4, 27), 4);

    puts("322. Coin Change: OK");
    return 0;
}
