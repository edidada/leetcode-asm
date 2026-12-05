#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(numberOfSteps(14), 6);
    CHECK_EQ_INT(numberOfSteps(8), 4);
    CHECK_EQ_INT(numberOfSteps(123), 12);
    CHECK_EQ_INT(numberOfSteps(0), 0);
    CHECK_EQ_INT(numberOfSteps(1), 1);
    CHECK_EQ_INT(numberOfSteps(2), 2);

    puts("1342. Number of Steps to Reduce a Number to Zero: OK");
    return 0;
}
