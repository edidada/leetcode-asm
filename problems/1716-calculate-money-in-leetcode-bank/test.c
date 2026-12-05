#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int totalMoney(int n);

int main(void)
{
    CHECK_EQ_INT(totalMoney(4), 10);
    CHECK_EQ_INT(totalMoney(10), 37);
    CHECK_EQ_INT(totalMoney(20), 96);
    CHECK_EQ_INT(totalMoney(1), 1);
    CHECK_EQ_INT(totalMoney(7), 28);
    CHECK_EQ_INT(totalMoney(8), 30);
    CHECK_EQ_INT(totalMoney(14), 63);
    CHECK_EQ_INT(totalMoney(28), 154);
    CHECK_EQ_INT(totalMoney(1000), 74926);

    puts("1716. Calculate Money in Leetcode Bank: OK");
    return 0;
}
