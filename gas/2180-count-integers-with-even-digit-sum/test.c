#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countEven(int num);

int main(void)
{
    CHECK_EQ_INT(countEven(4), 2);
    CHECK_EQ_INT(countEven(30), 14);
    CHECK_EQ_INT(countEven(1), 0);
    CHECK_EQ_INT(countEven(2), 1);
    CHECK_EQ_INT(countEven(10), 4);
    CHECK_EQ_INT(countEven(100), 49);
    CHECK_EQ_INT(countEven(1000), 499);

    puts("2180. Count Integers With Even Digit Sum: OK");
    return 0;
}
