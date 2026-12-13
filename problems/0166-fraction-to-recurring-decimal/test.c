#include "leetcode.h"
#include "test_util.h"

char *fractionToDecimal(int numerator, int denominator);

int main(void)
{
    CHECK_STR_EQ(fractionToDecimal(1, 2), "0.5");
    CHECK_STR_EQ(fractionToDecimal(2, 1), "2");
    CHECK_STR_EQ(fractionToDecimal(4, 333), "0.(012)");
    CHECK_STR_EQ(fractionToDecimal(1, 6), "0.1(6)");
    CHECK_STR_EQ(fractionToDecimal(-50, 8), "-6.25");
    CHECK_STR_EQ(fractionToDecimal(7, -12), "-0.58(3)");
    CHECK_STR_EQ(fractionToDecimal(0, -5), "0");
    CHECK_STR_EQ(fractionToDecimal(1, 3), "0.(3)");
    CHECK_STR_EQ(fractionToDecimal(-2147483648, 1), "-2147483648");

    puts("166. Fraction to Recurring Decimal: OK");
    return 0;
}