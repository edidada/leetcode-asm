#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int distMoney(int money, int children);

int main(void)
{
    CHECK_EQ_INT(distMoney(20, 3), 1);
    CHECK_EQ_INT(distMoney(16, 2), 2);
    CHECK_EQ_INT(distMoney(2, 2), -1);
    CHECK_EQ_INT(distMoney(4, 1), -1);
    CHECK_EQ_INT(distMoney(5, 1), 0);
    CHECK_EQ_INT(distMoney(8, 2), 0);
    CHECK_EQ_INT(distMoney(12, 3), 1);
    CHECK_EQ_INT(distMoney(16, 3), 1);
    CHECK_EQ_INT(distMoney(17, 2), 1);
    CHECK_EQ_INT(distMoney(18, 3), 2);
    CHECK_EQ_INT(distMoney(19, 3), 2);
    CHECK_EQ_INT(distMoney(23, 2), 1);
    CHECK_EQ_INT(distMoney(24, 2), 1);

    puts("2591. Distribute Money to Maximum Children: OK");
    return 0;
}
