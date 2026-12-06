#include "test_util.h"

int trailingZeroes(int n);

int main(void)
{
    CHECK_EQ_INT(trailingZeroes(3), 0);
    CHECK_EQ_INT(trailingZeroes(5), 1);
    CHECK_EQ_INT(trailingZeroes(0), 0);
    CHECK_EQ_INT(trailingZeroes(25), 6);
    CHECK_EQ_INT(trailingZeroes(100), 24);
    CHECK_EQ_INT(trailingZeroes(1000), 249);

    puts("172. Factorial Trailing Zeroes: OK");
    return 0;
}
