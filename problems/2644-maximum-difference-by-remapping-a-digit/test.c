#include "test_util.h"

int minMaxDifference(int num);

int main(void)
{
    CHECK_EQ_INT(minMaxDifference(90), 99);
    CHECK_EQ_INT(minMaxDifference(9), 9);
    CHECK_EQ_INT(minMaxDifference(1234), 9000);
    CHECK_EQ_INT(minMaxDifference(555), 944);

    puts("2644. Maximum Difference by Remapping a Digit: OK");
    return 0;
}
