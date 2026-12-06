#include "test_util.h"

int findNthDigit(int n);

int main(void)
{
    CHECK_EQ_INT(findNthDigit(3), 3);
    CHECK_EQ_INT(findNthDigit(11), 0);
    CHECK_EQ_INT(findNthDigit(12), 1);
    CHECK_EQ_INT(findNthDigit(1), 1);
    CHECK_EQ_INT(findNthDigit(10), 1);
    CHECK_EQ_INT(findNthDigit(9), 9);

    puts("400. Nth Digit: OK");
    return 0;
}
