#include <stdbool.h>
#include "test_util.h"

bool validDigit(int n, int x);

int main(void)
{
    CHECK_EQ_INT(validDigit(101, 0), 1);
    CHECK_EQ_INT(validDigit(232, 2), 0);
    CHECK_EQ_INT(validDigit(232, 3), 1);
    CHECK_EQ_INT(validDigit(0, 0), 0);
    CHECK_EQ_INT(validDigit(5, 5), 0);
    CHECK_EQ_INT(validDigit(15, 5), 1);

    puts("3908. Valid Digit Number: OK");
    return 0;
}