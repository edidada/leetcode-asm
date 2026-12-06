#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countGoodNumbers(long long n);

int main(void)
{
    CHECK_EQ_INT(countGoodNumbers(1), 5);
    CHECK_EQ_INT(countGoodNumbers(2), 20);
    CHECK_EQ_INT(countGoodNumbers(3), 100);
    CHECK_EQ_INT(countGoodNumbers(4), 400);
    CHECK_EQ_INT(countGoodNumbers(50), 564908303);
    CHECK_EQ_INT(countGoodNumbers(1000000000000000LL), 711414395);

    puts("1922. Count Good Numbers: OK");
    return 0;
}
