#include "test_util.h"

int brokenCalc(int startValue, int target);

int main(void)
{
    CHECK_EQ_INT(brokenCalc(2, 3), 2);
    CHECK_EQ_INT(brokenCalc(5, 8), 2);
    CHECK_EQ_INT(brokenCalc(3, 10), 3);
    CHECK_EQ_INT(brokenCalc(1, 1), 0);
    CHECK_EQ_INT(brokenCalc(1, 1000000000), 39);
    puts("991. Broken Calculator: OK");
    return 0;
}