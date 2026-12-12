#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxProductDigits(int n);

int main(void)
{
    CHECK_EQ_INT(maxProductDigits(31), 3);
    CHECK_EQ_INT(maxProductDigits(22), 4);
    CHECK_EQ_INT(maxProductDigits(124), 8);
    CHECK_EQ_INT(maxProductDigits(99), 81);
    CHECK_EQ_INT(maxProductDigits(1000), 0);

    puts("3536. Maximum Product of Two Digits: OK");
    return 0;
}
