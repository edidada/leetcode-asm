#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int accountBalanceAfterPurchase(int purchaseAmount);

int main(void)
{
    CHECK_EQ_INT(accountBalanceAfterPurchase(9), 90);
    CHECK_EQ_INT(accountBalanceAfterPurchase(15), 80);
    CHECK_EQ_INT(accountBalanceAfterPurchase(14), 90);
    CHECK_EQ_INT(accountBalanceAfterPurchase(0), 100);
    CHECK_EQ_INT(accountBalanceAfterPurchase(100), 0);
    CHECK_EQ_INT(accountBalanceAfterPurchase(5), 90);
    CHECK_EQ_INT(accountBalanceAfterPurchase(11), 90);
    CHECK_EQ_INT(accountBalanceAfterPurchase(25), 70);
    CHECK_EQ_INT(accountBalanceAfterPurchase(99), 0);

    puts("2806. Account Balance After Rounded Purchase: OK");
    return 0;
}
