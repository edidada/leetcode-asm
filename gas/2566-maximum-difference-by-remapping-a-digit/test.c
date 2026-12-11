#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minMaxDifference(int num);

int main(void)
{
    CHECK_EQ_INT(minMaxDifference(11891), 99009);
    CHECK_EQ_INT(minMaxDifference(90), 99);
    CHECK_EQ_INT(minMaxDifference(999), 999);
    CHECK_EQ_INT(minMaxDifference(123), 900);
    CHECK_EQ_INT(minMaxDifference(1), 9);

    puts("2566. Maximum Difference by Remapping a Digit: OK");
    return 0;
}
