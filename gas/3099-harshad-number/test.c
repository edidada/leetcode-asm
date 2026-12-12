#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int sumOfTheDigitsOfHarshadNumber(int x);

int main(void)
{
    CHECK_EQ_INT(sumOfTheDigitsOfHarshadNumber(18), 9);
    CHECK_EQ_INT(sumOfTheDigitsOfHarshadNumber(23), -1);
    CHECK_EQ_INT(sumOfTheDigitsOfHarshadNumber(1), 1);
    CHECK_EQ_INT(sumOfTheDigitsOfHarshadNumber(100), 1);
    CHECK_EQ_INT(sumOfTheDigitsOfHarshadNumber(99), -1);
    CHECK_EQ_INT(sumOfTheDigitsOfHarshadNumber(10), 1);
    CHECK_EQ_INT(sumOfTheDigitsOfHarshadNumber(12), 3);
    CHECK_EQ_INT(sumOfTheDigitsOfHarshadNumber(25), -1);

    puts("3099. Harshad Number: OK");
    return 0;
}
