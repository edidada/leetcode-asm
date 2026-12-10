#include "test_util.h"

int integerBreak(int n);

int main(void)
{
    CHECK_EQ_INT(integerBreak(2), 1);
    CHECK_EQ_INT(integerBreak(3), 2);
    CHECK_EQ_INT(integerBreak(4), 4);
    CHECK_EQ_INT(integerBreak(5), 6);
    CHECK_EQ_INT(integerBreak(8), 18);
    CHECK_EQ_INT(integerBreak(10), 36);

    puts("343. Integer Break: OK");
    return 0;
}
