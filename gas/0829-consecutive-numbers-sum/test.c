#include "test_util.h"

int consecutiveNumbersSum(int n);

int main(void)
{
    CHECK_EQ_INT(consecutiveNumbersSum(5), 2);
    CHECK_EQ_INT(consecutiveNumbersSum(9), 3);
    CHECK_EQ_INT(consecutiveNumbersSum(15), 4);
    CHECK_EQ_INT(consecutiveNumbersSum(1), 1);
    CHECK_EQ_INT(consecutiveNumbersSum(3), 2);
    puts("829. Consecutive Numbers Sum: OK");
    return 0;
}