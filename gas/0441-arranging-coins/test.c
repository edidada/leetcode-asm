#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(arrangeCoins(5), 2);
    CHECK_EQ_INT(arrangeCoins(8), 3);
    CHECK_EQ_INT(arrangeCoins(1), 1);
    CHECK_EQ_INT(arrangeCoins(0), 0);
    CHECK_EQ_INT(arrangeCoins(2), 1);
    CHECK_EQ_INT(arrangeCoins(3), 2);
    CHECK_EQ_INT(arrangeCoins(2147483647), 65535);

    puts("441. Arranging Coins: OK");
    return 0;
}
