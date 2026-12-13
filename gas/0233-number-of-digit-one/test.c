#include "test_util.h"

int countDigitOne(int n);

int main(void)
{
    CHECK_EQ_INT(countDigitOne(13), 6);
    CHECK_EQ_INT(countDigitOne(0), 0);
    CHECK_EQ_INT(countDigitOne(9), 1);
    CHECK_EQ_INT(countDigitOne(100), 21);
    CHECK_EQ_INT(countDigitOne(1000), 301);
    CHECK_EQ_INT(countDigitOne(1000000000), 900000001);

    puts("233. Number of Digit One: OK");
    return 0;
}