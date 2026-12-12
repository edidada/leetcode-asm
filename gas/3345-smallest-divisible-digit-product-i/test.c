#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int smallestNumber(int n, int t);

int main(void)
{
    CHECK_EQ_INT(smallestNumber(10, 2), 10);
    CHECK_EQ_INT(smallestNumber(15, 3), 16);
    CHECK_EQ_INT(smallestNumber(15, 4), 18);
    CHECK_EQ_INT(smallestNumber(1, 1), 1);
    CHECK_EQ_INT(smallestNumber(9, 10), 10);

    puts("3345. Smallest Divisible Digit Product I: OK");
    return 0;
}
