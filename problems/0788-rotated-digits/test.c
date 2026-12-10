#include "test_util.h"

int rotatedDigits(int n);

int main(void)
{
    CHECK_EQ_INT(rotatedDigits(10), 4);
    CHECK_EQ_INT(rotatedDigits(1), 0);
    CHECK_EQ_INT(rotatedDigits(2), 1);
    CHECK_EQ_INT(rotatedDigits(100), 40);
    puts("788. Rotated Digits: OK");
    return 0;
}