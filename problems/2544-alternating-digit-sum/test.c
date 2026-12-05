#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int alternateDigitSum(int n);

int main(void)
{
    CHECK_EQ_INT(alternateDigitSum(521), 4);
    CHECK_EQ_INT(alternateDigitSum(111), 1);
    CHECK_EQ_INT(alternateDigitSum(886996), 0);
    CHECK_EQ_INT(alternateDigitSum(10), 1);
    CHECK_EQ_INT(alternateDigitSum(9), 9);
    CHECK_EQ_INT(alternateDigitSum(1234), -2);
    CHECK_EQ_INT(alternateDigitSum(1000), 1);

    puts("2544. Alternating Digit Sum: OK");
    return 0;
}
