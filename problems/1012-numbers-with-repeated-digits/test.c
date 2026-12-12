#include "test_util.h"

int numDupDigitsAtMostN(int n);

int main(void)
{
    CHECK_EQ_INT(numDupDigitsAtMostN(20), 1);
    CHECK_EQ_INT(numDupDigitsAtMostN(100), 10);
    CHECK_EQ_INT(numDupDigitsAtMostN(1000), 262);
    CHECK_EQ_INT(numDupDigitsAtMostN(9), 0);
    CHECK_EQ_INT(numDupDigitsAtMostN(11), 1);
    puts("1012. Numbers With Repeated Digits: OK");
    return 0;
}